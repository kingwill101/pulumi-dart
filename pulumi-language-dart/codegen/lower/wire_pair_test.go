package lower

import (
	"testing"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
	"github.com/stretchr/testify/require"
)

func TestWirePairGetter(t *testing.T) {
	obj := schemair.Type{Kind: "object", DartType: "Options", ReferenceType: "Options"}
	flag := schemair.Type{Kind: "scalar", DartType: "bool"}
	p := schemair.Property{FieldName: "mode", TypeSpec: schemair.Type{Kind: "dynamic", DartType: "dynamic", WirePair: &[2]schemair.Type{flag, obj}}}
	spec := schemair.ObjectClass{UsesInputTypes: true}
	source := unionGetter(spec, p)
	require.Contains(t, source, "pulumi.Output<pulumi.Union<bool, Options>?>? get modeValue")
	require.Contains(t, source, "mode?.toOutput().apply")
	require.Contains(t, source, "null => null")
	require.Contains(t, source, "Options item => pulumi.Union<bool, Options>.fromT1(item)")
	require.Contains(t, source, "pulumi.decodeObject(item, Options.fromMap)")
	p.Required = true
	source = unionGetter(schemair.ObjectClass{}, p)
	require.NotContains(t, source, "null => null")
	require.Contains(t, source, "switch (mode)")
	spec.Properties = []schemair.Property{{FieldName: "modeValue"}}
	require.Empty(t, unionGetter(spec, p))
}
