package lower

import (
	"fmt"
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/darttext"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func pairGetter(spec schemair.ObjectClass, p schemair.Property, name string, pair [2]schemair.Type) string {
	typ := "pulumi.Union<" + pair[0].DartType + ", " + pair[1].DartType + ">"
	optional := ""
	source := p.FieldName
	if !p.Required {
		optional = "?"
	}
	if spec.UsesInputTypes {
		source = "value"
	}
	expr := pairExpression(pair, typ, source, p.FieldName, !p.Required)
	if !spec.UsesInputTypes {
		return fmt.Sprintf("%s%s get %s => %s;", typ, optional, name, expr)
	}
	return fmt.Sprintf("pulumi.Output<%s%s>%s get %s => %s%s.toOutput().apply<%s%s>((value) => %s);", typ, optional, optional, name, p.FieldName, optional, typ, optional, expr)
}

func pairExpression(pair [2]schemair.Type, typ, source, field string, nullable bool) string {
	var b strings.Builder
	fmt.Fprintf(&b, "switch (%s) { ", source)
	if nullable {
		b.WriteString("null => null, ")
	}
	for i, t := range pair {
		pattern := t.DartType
		switch t.Kind {
		case "object":
			fmt.Fprintf(&b, "%s item => %s.fromT%d(item), ", t.DartType, typ, i)
			pattern = "Map"
		case "map":
			pattern = "Map"
		case "array":
			pattern = "List"
		}
		expr := "item"
		if e := t.ElementType; e != nil && e.Kind == "object" {
			helper := "decodeMap"
			if t.Kind == "array" {
				helper = "decodeList"
			}
			expr = fmt.Sprintf("pulumi.%s<%s>(item, (entry) => entry is %s ? entry : pulumi.decodeObject(entry, %s.fromMap))", helper, e.DartType, e.DartType, e.DartType)
		} else if t.Kind != "scalar" {
			expr = DecodeExpression(t, "item")
		}
		fmt.Fprintf(&b, "%s item => %s.fromT%d(%s), ", pattern, typ, i, expr)
	}
	fmt.Fprintf(&b, "_ => throw FormatException(%s), }", darttext.StringLiteral("Invalid value for "+field))
	return b.String()
}
