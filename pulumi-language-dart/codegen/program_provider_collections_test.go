package codegen

import (
	"testing"

	"github.com/hashicorp/hcl/v2"
	"github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model"
	"github.com/pulumi/pulumi/pkg/v3/codegen/schema"
	"github.com/stretchr/testify/require"
	"github.com/zclconf/go-cty/cty"
)

func TestProviderMapKeepsColonInKeyWhenWrappingOutputs(t *testing.T) {
	t.Parallel()
	lowerer := programLowerer{names: map[string]string{"source": "source"}}
	obj := &model.ObjectConsExpression{Items: []model.ObjectConsItem{{
		Key:   &model.LiteralValueExpression{Value: cty.StringVal("region: west")},
		Value: &model.ScopeTraversalExpression{RootName: "source", Traversal: hcl.Traversal{hcl.TraverseRoot{Name: "source"}}, Parts: []model.Traversable{model.NewOutputType(model.StringType)}},
	}}}
	require.Empty(t, obj.Typecheck(true))
	got, err := lowerer.providerMapExpression("", obj, schema.StringType, false)
	require.NoError(t, err)
	require.Contains(t, got, "'region: west': .input(")
	obj.Items[0].Value = &model.LiteralValueExpression{Value: cty.StringVal("plain")}
	require.Empty(t, obj.Typecheck(true))
	got, err = lowerer.providerMapExpression("", obj, schema.StringType, false)
	require.NoError(t, err)
	require.Equal(t, "<String, String>{'region: west': 'plain'}", got)
}
