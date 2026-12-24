package codegen

import (
	"testing"

	"github.com/pulumi/pulumi/pkg/v3/codegen/schema"
	"github.com/stretchr/testify/require"
)

func TestWirePairOrderAndSchemaParity(t *testing.T) {
	text := rawPropertyTypeSpec{Type: "string"}
	list := rawPropertyTypeSpec{Type: "array", Items: &text}
	raw := rawPropertyTypeSpec{OneOf: []rawPropertyTypeSpec{list, text}}
	bound := &schema.UnionType{ElementTypes: []schema.Type{schema.StringType, &schema.ArrayType{ElementType: schema.StringType}}}
	want := dartTypeSpecFromSchemaType(bound, nil, true, "")
	require.NotNil(t, want.WirePair)
	require.Equal(t, "String", want.WirePair[0].DartType)
	require.Equal(t, "List<String>", want.WirePair[1].DartType)
	require.Equal(t, want, dartTypeSpecFromRawPropertyType(raw, nil, true, nil))
	require.Nil(t, dartTypeSpecFromRawPropertyType(raw, nil, false, nil).WirePair)
	raw.AnyOf, raw.OneOf = raw.OneOf, nil
	require.Nil(t, dartTypeSpecFromRawPropertyType(raw, nil, true, nil).WirePair)
}

func TestWirePairRejectsOverlappingAndUnresolvedAlternatives(t *testing.T) {
	text := makePackageTypeSpec("scalar", "String")
	obj := packageTypeSpec{Kind: "object", ReferenceType: "Options", DartType: "Options"}
	dict := packageTypeSpec{Kind: "map", ElementType: &text, DartType: "Map<String, String>"}
	require.Nil(t, binaryUnionType(dict, obj).WirePair)
	require.Nil(t, binaryUnionType(text, makePackageTypeSpec("dynamic", "dynamic")).WirePair)
	require.NotNil(t, binaryUnionType(obj, makePackageTypeSpec("scalar", "bool")).WirePair)
	obj.IsExternalRef = true
	require.Nil(t, binaryUnionType(text, obj).WirePair)
}
