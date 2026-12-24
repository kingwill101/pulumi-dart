package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func unionGetter(spec schemair.ObjectClass, p schemair.Property) string {
	if p.TypeSpec.ScalarUnion == "" && p.TypeSpec.WirePair == nil {
		return ""
	}
	name := p.FieldName + "Value"
	for _, other := range spec.Properties {
		if other.FieldName == name {
			return ""
		}
	}
	typ := "pulumi." + p.TypeSpec.ScalarUnion
	if pair := p.TypeSpec.WirePair; pair != nil {
		return pairGetter(spec, p, name, *pair)
	}
	optional := ""
	if !p.Required {
		optional = "?"
	}
	decode := typ + ".fromValue"
	if !spec.UsesInputTypes {
		expr := decode + "(" + p.FieldName + ")"
		if !p.Required {
			expr = "pulumi.decodeOptional(" + p.FieldName + ", " + decode + ")"
		}
		return fmt.Sprintf("%s%s get %s => %s;", typ, optional, name, expr)
	}
	if !p.Required {
		decode = "(value) => value == null ? null : " + decode + "(value)"
	}
	return fmt.Sprintf("pulumi.Output<%s%s>%s get %s => %s%s.toOutput().apply<%s%s>(%s);", typ, optional, optional, name, p.FieldName, optional, typ, optional, decode)
}
