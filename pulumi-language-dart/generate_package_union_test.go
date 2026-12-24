package main

import (
	"context"
	"testing"

	pulumirpc "github.com/pulumi/pulumi/sdk/v3/proto/go"
	"github.com/stretchr/testify/require"
)

func TestGeneratePackageTaggedObjectUnion(t *testing.T) {
	target := t.TempDir()
	schema := `{
 "name":"sample","version":"1.0.0",
 "types":{
 "sample:index:Cat":{"type":"object","properties":{"kind":{"type":"string"},"lives":{"type":"integer"}}},
 "sample:index:Dog":{"type":"object","properties":{"kind":{"type":"string"},"name":{"type":"string"}}}
 },
 "resources":{"sample:index:Pet":{"inputProperties":{"choice":{
 "oneOf":[{"$ref":"#/types/sample:index:Cat"},{"$ref":"#/types/sample:index:Dog"}],
 "discriminator":{"propertyName":"kind","mapping":{"dog":"#/types/sample:index:Dog","cat":"#/types/sample:index:Cat"}}
 }}}}
 }`
	_, err := (&dartLanguageHost{}).GeneratePackage(context.Background(), &pulumirpc.GeneratePackageRequest{Directory: target, Schema: schema})
	require.NoError(t, err)
	_, source := readGeneratedPackageLibraries(t, target, "pulumi_sample")
	require.Contains(t, source, "sealed class PetArgsChoiceUnion")
	require.Contains(t, source, "'cat' => PetArgsChoiceUnionAsCat(Cat.fromMap(map))")
	require.Contains(t, source, "'dog' => PetArgsChoiceUnionAsDog(Dog.fromMap(map))")
	require.Contains(t, source, "import 'cat.dart';")
	require.Contains(t, source, "import 'dog.dart';")
}
