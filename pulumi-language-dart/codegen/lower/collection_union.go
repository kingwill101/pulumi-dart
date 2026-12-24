package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

// Build the collection type and decoder together. Explicit element types keep
// Dart from inferring dynamic inside nested closures.
func collectionDecoder(t schemair.Type, tagged, field, source string) (string, string) {
	if t.Kind == "map" || t.Kind == "array" {
		element, decode := collectionDecoder(*t.ElementType, tagged, field, "")
		outer, helper := "List<", "decodeList"
		if t.Kind == "map" {
			outer, helper = "Map<String, ", "decodeMap"
		}
		typ := outer + element + ">"
		prefix := ""
		if source == "" {
			prefix, source = "(items) => ", "items"
		}
		return typ, fmt.Sprintf("%spulumi.%s<%s>(%s, %s)", prefix, helper, element, source, decode)
	}
	if pair := t.WirePair; pair != nil {
		typ := "pulumi.Union<" + pair[0].DartType + ", " + pair[1].DartType + ">"
		return typ, "(entry) => " + pairExpression(*pair, typ, "entry", field, false)
	}
	if tagged == "" {
		tagged = "pulumi." + t.ScalarUnion
	}
	return tagged, tagged + ".fromValue"
}

func collectionGetter(spec schemair.ObjectClass, p schemair.Property, name, tagged string) string {
	source := ""
	if !spec.UsesInputTypes && p.Required {
		source = p.FieldName
	}
	typ, decode := collectionDecoder(p.TypeSpec, tagged, p.FieldName, source)
	optional := ""
	if !p.Required {
		optional = "?"
	}
	if spec.UsesInputTypes {
		if !p.Required {
			decode = fmt.Sprintf("(value) => pulumi.decodeOptional<%s>(value, %s)", typ, decode)
		}
		return fmt.Sprintf("pulumi.Output<%s%s>%s get %s => %s%s.toOutput().apply<%s%s>(%s);", typ, optional, optional, name, p.FieldName, optional, typ, optional, decode)
	}
	if !p.Required {
		return fmt.Sprintf("%s? get %s => pulumi.decodeOptional<%s>(%s, %s);", typ, name, typ, p.FieldName, decode)
	}
	return fmt.Sprintf("%s get %s => %s;", typ, name, decode)
}
