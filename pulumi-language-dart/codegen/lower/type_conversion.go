package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func NeedsDecodeConversion(typeSpec schemair.Type) bool {
	switch typeSpec.Kind {
	case "enum", "object":
		return typeSpec.ReferenceType != ""
	case "array", "map":
		// Provider RPC payloads use runtime-typed List/Map objects. Decode every
		// collection layer so nested generic types are rebuilt instead of relying
		// on a shallow cast at the outer boundary.
		return true
	default:
		return false
	}
}

func NeedsEncodeConversion(typeSpec schemair.Type) bool {
	switch typeSpec.Kind {
	case "enum", "object":
		return typeSpec.ReferenceType != ""
	case "array", "map":
		return NeedsEncodeConversion(ElementType(typeSpec))
	default:
		return false
	}
}

func WireType(typeSpec schemair.Type) string {
	switch typeSpec.Kind {
	case "enum":
		if typeSpec.ReferenceWireType != "" {
			return typeSpec.ReferenceWireType
		}
	case "object":
		return "Map<String, dynamic>"
	case "array":
		return fmt.Sprintf("List<%s>", WireType(ElementType(typeSpec)))
	case "map":
		return fmt.Sprintf("Map<String, %s>", WireType(ElementType(typeSpec)))
	}
	if typeSpec.DartType != "" {
		return typeSpec.DartType
	}
	return "dynamic"
}

func DecodeExpression(typeSpec schemair.Type, sourceExpr string) string {
	switch typeSpec.Kind {
	case "enum":
		return fmt.Sprintf("pulumi.decodeEnum(%s, %s.fromValue)", sourceExpr, typeSpec.ReferenceType)
	case "object":
		if typeSpec.ReferenceType == "" {
			return fmt.Sprintf("(%s as Map).cast<String, dynamic>()", sourceExpr)
		}
		return fmt.Sprintf("pulumi.decodeObject(%s, %s.fromMap)", sourceExpr, typeSpec.ReferenceType)
	case "array":
		element := ElementType(typeSpec)
		switch element.Kind {
		case "object":
			if element.ReferenceType != "" {
				return fmt.Sprintf("pulumi.decodeObjectList(%s, %s.fromMap)", sourceExpr, element.ReferenceType)
			}
		case "enum":
			return fmt.Sprintf("pulumi.decodeEnumList(%s, %s.fromValue)", sourceExpr, element.ReferenceType)
		}
		return fmt.Sprintf("pulumi.decodeList(%s, %s)", sourceExpr, DecoderFunction(element))
	case "map":
		element := ElementType(typeSpec)
		switch element.Kind {
		case "object":
			if element.ReferenceType != "" {
				return fmt.Sprintf("pulumi.decodeObjectMap(%s, %s.fromMap)", sourceExpr, element.ReferenceType)
			}
		case "enum":
			return fmt.Sprintf("pulumi.decodeEnumMap(%s, %s.fromValue)", sourceExpr, element.ReferenceType)
		}
		return fmt.Sprintf("pulumi.decodeMap(%s, %s)", sourceExpr, DecoderFunction(element))
	case "dynamic":
		return sourceExpr
	default:
		switch typeSpec.DartType {
		case "String":
			return fmt.Sprintf("pulumi.decodeString(%s)", sourceExpr)
		case "bool":
			return fmt.Sprintf("pulumi.decodeBool(%s)", sourceExpr)
		case "int":
			return fmt.Sprintf("pulumi.decodeInt(%s)", sourceExpr)
		case "double":
			return fmt.Sprintf("pulumi.decodeNumber(%s)", sourceExpr)
		case "", "dynamic":
			return sourceExpr
		default:
			return fmt.Sprintf("%s as %s", sourceExpr, typeSpec.DartType)
		}
	}
}
