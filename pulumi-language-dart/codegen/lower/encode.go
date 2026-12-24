package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func EncodeExpression(typeSpec schemair.Type, sourceExpr string) string {
	switch typeSpec.Kind {
	case "enum":
		return fmt.Sprintf("%s.wireValue", sourceExpr)
	case "object":
		if typeSpec.ReferenceType != "" {
			return fmt.Sprintf("%s.toMap()", sourceExpr)
		}
	case "array":
		element := ElementType(typeSpec)
		if NeedsEncodeConversion(element) {
			return fmt.Sprintf("pulumi.Input.encodeList<%s, %s>(%s, (value) => %s)", element.DartType, WireType(element), sourceExpr, EncodeExpression(element, "value"))
		}
	case "map":
		element := ElementType(typeSpec)
		if NeedsEncodeConversion(element) {
			return fmt.Sprintf("pulumi.Input.encodeMapValues<%s, %s>(%s, (value) => %s)", element.DartType, WireType(element), sourceExpr, EncodeExpression(element, "value"))
		}
	}
	return sourceExpr
}
