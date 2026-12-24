package codegen

import (
	"testing"

	"github.com/stretchr/testify/require"
)

func TestTaggedObjectUnionRequiresUnambiguousLocalVariants(t *testing.T) {
	tokens := []string{"sample:index:Cat", "sample:index:Dog"}
	named := map[string]packageNamedTypeRef{
		tokens[0]: {Name: "Cat", Kind: "object", UseReferenceType: true},
		tokens[1]: {Name: "Dog", Kind: "object", UseReferenceType: true},
	}
	mapping := map[string]string{"dog": "#/types/sample:index:Dog", "cat": "#/types/sample:index:Cat"}
	union := taggedObjectUnion("kind", mapping, tokens, named)
	require.NotNil(t, union)
	require.Equal(t, "cat", union.Variants[0].Tag)
	require.Equal(t, "Dog", union.Variants[1].TypeName)
	require.Nil(t, taggedObjectUnion("", mapping, tokens, named))
	require.Nil(t, taggedObjectUnion("kind", map[string]string{"dog": tokens[1]}, tokens, named))
	require.Nil(t, taggedObjectUnion("kind", map[string]string{"dog": tokens[1], "hound": tokens[1]}, tokens, named))
	require.Nil(t, taggedObjectUnion("kind", map[string]string{"dog": tokens[1], "other": "#/types/other:index:Cat"}, tokens, named))
	named[tokens[1]] = named[tokens[0]]
	require.Nil(t, taggedObjectUnion("kind", mapping, tokens, named))
}
