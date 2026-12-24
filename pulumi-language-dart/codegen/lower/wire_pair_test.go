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
	source := typedGetter(spec, p, "")
	require.Contains(t, source, "pulumi.Output<pulumi.Union<bool, Options>?>? get modeValue")
	require.Contains(t, source, "mode?.toOutput().apply")
	require.Contains(t, source, "null => null")
	require.Contains(t, source, "Options item => pulumi.Union<bool, Options>.fromT1(item)")
	require.Contains(t, source, "pulumi.decodeObject(item, Options.fromMap)")
	p.Required = true
	source = typedGetter(schemair.ObjectClass{}, p, "")
	require.NotContains(t, source, "null => null")
	require.Contains(t, source, "switch (mode)")
	spec.Properties = []schemair.Property{{FieldName: "modeValue"}}
	require.Empty(t, typedGetter(spec, p, ""))
}

func TestTaggedGetters(t *testing.T) {
	p := schemair.Property{FieldName: "pet", Required: true, TypeSpec: schemair.Type{Kind: "dynamic", DartType: "dynamic", TaggedUnion: &schemair.TaggedUnion{Key: "kind"}}}
	spec := schemair.ObjectClass{ClassName: "Owner", Properties: []schemair.Property{p}}
	getter := func() string { return ObjectClass(spec, nil, "").Properties[0].UnionGetter }
	require.Contains(t, getter(), "OwnerPetUnion get petValue => OwnerPetUnion.fromValue(pet)")
	spec.UsesInputTypes = true
	require.Contains(t, getter(), "pulumi.decodeUnionInput<OwnerPetUnion>(pet, OwnerPetUnion.fromValue)")
	spec.AllowMissingProperties = true
	require.Contains(t, getter(), "null => null, final input => pulumi.decodeUnionInput<OwnerPetUnion?>")
	spec.Properties = append(spec.Properties, schemair.Property{FieldName: "petValue"})
	require.Empty(t, getter())
}
