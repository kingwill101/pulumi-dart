package lower

import (
	"testing"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
	"github.com/stretchr/testify/require"
)

func TestCollectionUnionGetter(t *testing.T) {
	leaf := schemair.Type{Kind: "dynamic", DartType: "dynamic", ScalarUnion: "StringOrInt"}
	list := schemair.Type{Kind: "array", DartType: "List<dynamic>", ElementType: &leaf}
	nested := schemair.Type{Kind: "map", DartType: "Map<String, List<dynamic>>", ElementType: &list}
	p := schemair.Property{FieldName: "values", TypeSpec: nested, Required: true}
	spec := schemair.ObjectClass{ClassName: "Config", Properties: []schemair.Property{p}}
	render := func() string { return ObjectClass(spec, nil, "").Properties[0].UnionGetter }
	require.Equal(t, "Map<String, List<pulumi.StringOrInt>> get valuesValue => pulumi.decodeMap<List<pulumi.StringOrInt>>(values, (items) => pulumi.decodeList<pulumi.StringOrInt>(items, pulumi.StringOrInt.fromValue));", render())
	spec.AllowMissingProperties = true
	require.Contains(t, render(), "pulumi.decodeOptional<Map<String, List<pulumi.StringOrInt>>>")
	spec.UsesInputTypes = true
	require.Contains(t, render(), "values?.toOutput().apply<Map<String, List<pulumi.StringOrInt>>?>")
	leaf.ScalarUnion = ""
	require.Empty(t, render())
	leaf.TaggedUnion = &schemair.TaggedUnion{Key: "kind"}
	require.Contains(t, render(), "ConfigValuesUnion.fromValue")
	require.Len(t, ObjectClass(spec, nil, "").Unions, 1)
	leaf.TaggedUnion = nil
	leaf.WirePair = &[2]schemair.Type{{Kind: "scalar", DartType: "bool"}, {Kind: "object", DartType: "Mode", ReferenceType: "Mode"}}
	require.Contains(t, render(), "pulumi.decodeList<pulumi.Union<bool, Mode>>")
	require.Contains(t, render(), "pulumi.decodeObject(item, Mode.fromMap)")
	spec.Properties = append(spec.Properties, schemair.Property{FieldName: "valuesValue"})
	require.Empty(t, render())
}
