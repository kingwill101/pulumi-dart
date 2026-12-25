// Package wirecompat verifies Dart property interchange with Pulumi's Go SDK.
package wirecompat

import (
	"os"
	"os/exec"
	"path/filepath"
	"testing"

	"github.com/pulumi/pulumi/sdk/v3/go/common/resource"
	"github.com/pulumi/pulumi/sdk/v3/go/common/resource/asset"
	"github.com/pulumi/pulumi/sdk/v3/go/common/resource/plugin"
	"github.com/stretchr/testify/require"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/structpb"
)

func runDartProbe(t *testing.T, probe, path string) {
	t.Helper()
	cmd := exec.CommandContext(t.Context(), "dart", "test/test_utils/"+probe, path)
	cmd.Dir = filepath.Join("..", "..", "packages", "pulumi-dart")
	log, err := cmd.CombinedOutput()
	require.NoError(t, err, "Dart wire probe failed (run dart pub get in packages/pulumi-dart first): %s", log)
}

func TestDartPropertyEncoding(t *testing.T) {
	dir := t.TempDir()
	runDartProbe(t, "wire_probe.dart", dir)
	opts := plugin.MarshalOptions{KeepResources: true, KeepUnknowns: true, KeepSecrets: true}
	for _, mode := range []string{"resource", "rpc", "partial"} {
		t.Run(mode, func(t *testing.T) {
			raw, err := os.ReadFile(filepath.Join(dir, mode+".pb"))
			require.NoError(t, err)
			wire := new(structpb.Struct)
			require.NoError(t, proto.Unmarshal(raw, wire))
			// Check semantics on both sides of Go's normalization of preview IDs.
			props, err := plugin.UnmarshalProperties(wire, opts)
			require.NoError(t, err)
			checkProperties(t, props, mode)
			normalized, err := plugin.MarshalProperties(props, opts)
			require.NoError(t, err)
			roundTrip, err := plugin.UnmarshalProperties(normalized, opts)
			require.NoError(t, err)
			checkProperties(t, roundTrip, mode)
		})
	}
}

func checkProperties(t *testing.T, props resource.PropertyMap, mode string) {
	t.Helper()
	for _, key := range []resource.PropertyKey{"component", "known", "preview"} {
		require.True(t, props[key].IsResourceReference(), "%s must be a resource reference", key)
	}
	require.True(t, props["component"].ResourceReferenceValue().ID.IsNull(), "component ID must be absent")
	known := props["known"].ResourceReferenceValue().ID
	require.True(t, known.IsString())
	require.Equal(t, "provider-id", known.StringValue())
	preview := props["preview"].ResourceReferenceValue()
	require.Equal(t, resource.URN("urn:pulumi:dev::proj::pulumi:providers:aws::preview"), preview.URN)
	require.True(t, preview.ID.IsComputed(), "preview ID must be unknown, not absent")

	require.True(t, props["asset"].IsAsset())
	require.Equal(t, "example", props["asset"].AssetValue().Text)
	require.True(t, props["secret"].IsSecret())
	require.Equal(t, resource.NewProperty("test"), props["secret"].SecretValue().Element)

	// The default RPC mode collapses a nested unknown sentinel. Resource
	// properties encode the same preview ID as an empty string instead.
	if mode == "rpc" {
		require.True(t, props["nested"].IsComputed())
	} else {
		require.True(t, props["nested"].IsArray())
		items := props["nested"].ArrayValue()
		require.Len(t, items, 1)
		require.True(t, items[0].IsResourceReference())
		ref := items[0].ResourceReferenceValue()
		require.Equal(t, preview.URN, ref.URN)
		require.True(t, ref.ID.IsComputed())
	}
	if mode == "partial" {
		require.True(t, props["partial"].IsArray())
		items := props["partial"].ArrayValue()
		require.Len(t, items, 2)
		require.True(t, items[0].IsComputed())
		require.True(t, items[0].Input().Element.IsNumber())
		require.Equal(t, resource.NewProperty(2.0), items[1])
	} else {
		require.True(t, props["partial"].IsComputed())
		require.True(t, props["partial"].Input().Element.IsArray())
	}
}

// Construct the values independently of the Dart writer so matching bugs
// in the Dart encoder and decoder cannot hide an incompatible wire format.
func TestDartPropertyDecoding(t *testing.T) {
	const owner resource.URN = "urn:pulumi:dev::proj::pkg:index:Component::owner"
	text, err := asset.FromText("example")
	require.NoError(t, err)
	props := resource.PropertyMap{
		"component": resource.MakeComponentResourceReference(owner, ""),
		"known":     resource.MakeCustomResourceReference("urn:pulumi:dev::proj::pkg:index:Item::known", "item-id", ""),
		"preview":   resource.MakeCustomResourceReference("urn:pulumi:dev::proj::pkg:index:Item::preview", "", ""),
		"provider":  resource.MakeCustomResourceReference("urn:pulumi:dev::proj::pulumi:providers:aws::preview", "", ""),
		"asset":     resource.NewProperty(text),
		"secret":    resource.MakeSecret(resource.NewProperty("example")),
		"partial":   resource.NewProperty([]resource.PropertyValue{resource.MakeComputed(resource.NewProperty(0.0)), resource.NewProperty(2.0)}),
		"output": resource.NewProperty(resource.Output{
			Known: false, Secret: true, Dependencies: []resource.URN{owner},
		}),
	}
	wire, err := plugin.MarshalProperties(props, plugin.MarshalOptions{KeepResources: true, KeepUnknowns: true, KeepSecrets: true, KeepOutputValues: true})
	require.NoError(t, err)
	raw, err := proto.Marshal(wire)
	require.NoError(t, err)
	path := filepath.Join(t.TempDir(), "upstream.pb")
	require.NoError(t, os.WriteFile(path, raw, 0600))
	runDartProbe(t, "wire_decode_probe.dart", path)
}
