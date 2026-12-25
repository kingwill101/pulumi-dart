package wirecompat

import (
	"os"
	"path/filepath"
	"testing"

	"github.com/pulumi/pulumi/sdk/v3/go/common/resource"
	"github.com/pulumi/pulumi/sdk/v3/go/common/resource/archive"
	"github.com/pulumi/pulumi/sdk/v3/go/common/resource/asset"
	"github.com/pulumi/pulumi/sdk/v3/go/common/resource/plugin"
	"github.com/stretchr/testify/require"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/structpb"
)

// Exercise a full Go -> Dart -> Go round trip. The Dart probe rebuilds each
// property from runtime values rather than forwarding the original protobuf.
func TestDartPropertyRoundTrip(t *testing.T) {
	const raw = "\x00hello \x80\xfe\xff world\xf0\x28"
	deps := []resource.URN{"urn:pulumi:dev::proj::pkg:index:Item::second", "urn:pulumi:dev::proj::pkg:index:Item::first"}
	text, err := asset.FromText("nested payload")
	require.NoError(t, err)
	inner, err := archive.FromAssets(map[string]any{"file.txt": text})
	require.NoError(t, err)
	outer, err := archive.FromAssets(map[string]any{"inner": inner})
	require.NoError(t, err)
	props := resource.PropertyMap{
		"archive":     resource.NewProperty(outer),
		"bytes":       resource.NewProperty(raw),
		"known":       resource.NewProperty(resource.Output{Known: true, Element: resource.NewProperty("ready"), Dependencies: deps}),
		"preview":     resource.NewProperty(resource.Output{Secret: true, Dependencies: deps}),
		"secretBytes": resource.NewProperty(resource.Output{Known: true, Secret: true, Element: resource.NewProperty(raw), Dependencies: deps}),
	}
	opts := plugin.MarshalOptions{KeepUnknowns: true, KeepSecrets: true, KeepOutputValues: true, KeepByteString: true}
	wire, err := plugin.MarshalProperties(props, opts)
	require.NoError(t, err)
	encoded, err := proto.Marshal(wire)
	require.NoError(t, err)
	dir := t.TempDir()
	require.NoError(t, os.WriteFile(filepath.Join(dir, "request.pb"), encoded, 0600))
	runDartProbe(t, "wire_roundtrip_probe.dart", dir)
	response, err := os.ReadFile(filepath.Join(dir, "response.pb"))
	require.NoError(t, err)
	decoded := new(structpb.Struct)
	require.NoError(t, proto.Unmarshal(response, decoded))
	got, err := plugin.UnmarshalProperties(decoded, opts)
	require.NoError(t, err)
	require.Equal(t, props["bytes"], got["bytes"])
	require.True(t, got["archive"].IsArchive())
	nested, ok := got["archive"].ArchiveValue().Assets["inner"].(*archive.Archive)
	require.True(t, ok, "missing inner archive")
	file, ok := nested.Assets["file.txt"].(*asset.Asset)
	require.True(t, ok, "missing nested text asset")
	require.Equal(t, text.Text, file.Text)
	for _, key := range []resource.PropertyKey{"known", "preview", "secretBytes"} {
		t.Run(string(key), func(t *testing.T) {
			require.True(t, got[key].IsOutput(), "output envelope lost")
			want, actual := props[key].OutputValue(), got[key].OutputValue()
			require.Equal(t, want.Known, actual.Known)
			require.Equal(t, want.Secret, actual.Secret)
			require.ElementsMatch(t, want.Dependencies, actual.Dependencies)
			if want.Known {
				require.Equal(t, want.Element, actual.Element)
			}
		})
	}
}
