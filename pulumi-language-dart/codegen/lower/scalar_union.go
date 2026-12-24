package lower

import (
	"fmt"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func typedGetter(spec schemair.ObjectClass, p schemair.Property, taggedName string) string {
	leaf := p.TypeSpec.CollectionLeaf()
	if taggedName == "" && leaf.ScalarUnion == "" && leaf.WirePair == nil {
		return ""
	}
	name := p.FieldName + "Value"
	for _, other := range spec.Properties {
		if other.FieldName == name {
			return ""
		}
	}
	if p.TypeSpec.Kind == "array" || p.TypeSpec.Kind == "map" {
		return collectionGetter(spec, p, name, taggedName)
	}
	typ := "pulumi." + p.TypeSpec.ScalarUnion
	if pair := p.TypeSpec.WirePair; pair != nil {
		return pairGetter(spec, p, name, *pair)
	}
	optional := ""
	if !p.Required {
		optional = "?"
	}
	if taggedName != "" {
		typ = taggedName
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
	if taggedName != "" {
		source := p.FieldName
		if !p.Required {
			source = "switch (" + source + ") { null => null, final input => pulumi.decodeUnionInput<" + typ + "?>(input, " + decode + "), }"
		} else {
			source = "pulumi.decodeUnionInput<" + typ + ">(" + source + ", " + decode + ")"
		}
		return fmt.Sprintf("pulumi.Output<%s%s>%s get %s => %s;", typ, optional, optional, name, source)
	}
	return fmt.Sprintf("pulumi.Output<%s%s>%s get %s => %s%s.toOutput().apply<%s%s>(%s);", typ, optional, optional, name, p.FieldName, optional, typ, optional, decode)
}
