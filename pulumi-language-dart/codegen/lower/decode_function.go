package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

// DecoderFunction returns a function expression that decodes a wire value of
// the given type. It prefers runtime helper tear-offs so generated code does
// not need inline casts or immediately invoked closures.
func DecoderFunction(typeSpec schemair.Type) string {
	switch typeSpec.Kind {
	case "enum":
		return fmt.Sprintf("(value) => pulumi.decodeEnum(value, %s.fromValue)", typeSpec.ReferenceType)
	case "object":
		if typeSpec.ReferenceType == "" {
			return "(value) => (value as Map).cast<String, dynamic>()"
		}
		return fmt.Sprintf("(value) => pulumi.decodeObject(value, %s.fromMap)", typeSpec.ReferenceType)
	case "array":
		element := ElementType(typeSpec)
		switch element.Kind {
		case "object":
			if element.ReferenceType != "" {
				return fmt.Sprintf("(value) => pulumi.decodeObjectList(value, %s.fromMap)", element.ReferenceType)
			}
		case "enum":
			return fmt.Sprintf("(value) => pulumi.decodeEnumList(value, %s.fromValue)", element.ReferenceType)
		}
		return fmt.Sprintf("(value) => pulumi.decodeList(value, %s)", DecoderFunction(element))
	case "map":
		element := ElementType(typeSpec)
		switch element.Kind {
		case "object":
			if element.ReferenceType != "" {
				return fmt.Sprintf("(value) => pulumi.decodeObjectMap(value, %s.fromMap)", element.ReferenceType)
			}
		case "enum":
			return fmt.Sprintf("(value) => pulumi.decodeEnumMap(value, %s.fromValue)", element.ReferenceType)
		}
		return fmt.Sprintf("(value) => pulumi.decodeMap(value, %s)", DecoderFunction(element))
	case "dynamic":
		return "(value) => value"
	default:
		switch typeSpec.DartType {
		case "String":
			return "pulumi.decodeString"
		case "bool":
			return "pulumi.decodeBool"
		case "int":
			return "pulumi.decodeInt"
		case "double":
			return "pulumi.decodeNumber"
		case "":
			return "(value) => value"
		default:
			return fmt.Sprintf("(value) => value as %s", typeSpec.DartType)
		}
	}
}

// NullableDecodeExpression decodes a potentially-null wire value, preserving null.
func NullableDecodeExpression(typeSpec schemair.Type, sourceExpr string) string {
	switch typeSpec.Kind {
	case "enum":
		return fmt.Sprintf("pulumi.decodeEnumOptional(%s, %s.fromValue)", sourceExpr, typeSpec.ReferenceType)
	case "object":
		if typeSpec.ReferenceType != "" {
			return fmt.Sprintf("pulumi.decodeNullableObject(%s, %s.fromMap)", sourceExpr, typeSpec.ReferenceType)
		}
	}
	return fmt.Sprintf("pulumi.decodeOptional(%s, %s)", sourceExpr, DecoderFunction(typeSpec))
}
