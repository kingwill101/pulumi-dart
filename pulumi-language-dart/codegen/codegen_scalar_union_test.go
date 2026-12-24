package codegen

import (
	"testing"

	"github.com/pulumi/pulumi/pkg/v3/codegen/schema"
	"github.com/stretchr/testify/require"
)

func TestScalarUnionViews(t *testing.T) {
	for _, test := range []struct {
		wire  string
		bound schema.Type
		want  string
	}{
		{"integer", schema.IntType, "StringOrInt"},
		{"boolean", schema.BoolType, "StringOrBool"},
		{"number", schema.NumberType, ""},
		{"string", schema.StringType, ""},
	} {
		t.Run(test.wire, func(t *testing.T) {
			raw := rawPropertyTypeSpec{OneOf: []rawPropertyTypeSpec{{Type: "string"}, {Type: test.wire}}}
			bound := &schema.UnionType{ElementTypes: []schema.Type{test.bound, schema.StringType}}
			require.Equal(t, test.want, dartTypeSpecFromSchemaType(bound, nil, true, "").ScalarUnion)
			require.Equal(t, test.want, dartTypeSpecFromRawPropertyType(raw, nil, true, nil).ScalarUnion)
			raw.OneOf = append(raw.OneOf, rawPropertyTypeSpec{Type: "number"})
			require.Empty(t, dartTypeSpecFromRawPropertyType(raw, nil, true, nil).ScalarUnion)
			bound.ElementTypes = append(bound.ElementTypes, schema.NumberType)
			require.Empty(t, dartTypeSpecFromSchemaType(bound, nil, true, "").ScalarUnion)
		})
	}
}
