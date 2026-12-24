package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/darttext"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func ObjectFromMapExpression(objectClass schemair.ObjectClass, property schemair.Property) string {
	sourceExpr := fmt.Sprintf("map[%s]", darttext.StringLiteral(property.Name))
	typeSpec := PropertyType(property)
	if objectClass.UsesInputTypes {
		switch typeSpec.Kind {
		case "enum":
			if property.Required {
				return fmt.Sprintf("pulumi.decodeEnumInput(%s, %s.fromValue)", sourceExpr, typeSpec.ReferenceType)
			}
			return fmt.Sprintf("pulumi.decodeEnumOptionalInput(%s, %s.fromValue)", sourceExpr, typeSpec.ReferenceType)
		case "object":
			if typeSpec.ReferenceType != "" {
				if property.Required {
					return fmt.Sprintf("pulumi.decodeObjectInput(%s, %s.fromMap)", sourceExpr, typeSpec.ReferenceType)
				}
				return fmt.Sprintf("pulumi.decodeOptionalObjectInput(%s, %s.fromMap)", sourceExpr, typeSpec.ReferenceType)
			}
		}
		if property.Required {
			return fmt.Sprintf("pulumi.decodeInput(%s, %s)", sourceExpr, DecoderFunction(typeSpec))
		}
		return fmt.Sprintf("pulumi.decodeOptionalInput(%s, %s)", sourceExpr, DecoderFunction(typeSpec))
	}
	if property.Required {
		return DecodeExpression(typeSpec, sourceExpr)
	}
	return NullableDecodeExpression(typeSpec, sourceExpr)
}

func ObjectToMapExpressionFromSource(objectClass schemair.ObjectClass, property schemair.Property, sourceExpr string) string {
	typeSpec := PropertyType(property)
	if objectClass.UsesInputTypes {
		if !NeedsEncodeConversion(typeSpec) {
			return sourceExpr
		}
		mapping := "mapOptionalInputValue"
		if property.Required {
			mapping = "mapInputValue"
		}
		return fmt.Sprintf("pulumi.Input.%s<%s, %s>(%s, (value) => %s)", mapping, typeSpec.DartType, WireType(typeSpec), sourceExpr, EncodeExpression(typeSpec, "value"))
	}
	if !NeedsEncodeConversion(typeSpec) {
		return sourceExpr
	}
	if property.Required {
		return EncodeExpression(typeSpec, sourceExpr)
	}
	switch typeSpec.Kind {
	case "object":
		return fmt.Sprintf("%s?.toMap()", sourceExpr)
	case "enum":
		return fmt.Sprintf("%s?.wireValue", sourceExpr)
	default:
		return NullGuardedExpression(sourceExpr, EncodeExpression(typeSpec, "guardedValue"))
	}
}

func ObjectToMapExpression(objectClass schemair.ObjectClass, property schemair.Property) string {
	return ObjectToMapExpressionFromSource(objectClass, property, property.FieldName)
}
