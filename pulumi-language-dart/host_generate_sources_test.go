package main

import (
	"os"
	"os/exec"
	"path/filepath"
	"testing"

	pulumirpc "github.com/pulumi/pulumi/sdk/v3/proto/go"
	"github.com/stretchr/testify/require"
)

func TestGeneratePackageFormatsOnlyGeneratedSources(t *testing.T) {
	dart, err := exec.LookPath("dart")
	if err != nil {
		t.Skip("Dart SDK not on PATH")
	}
	target := t.TempDir()
	userFile := filepath.Join(target, "lib", "custom.dart")
	require.NoError(t, os.MkdirAll(filepath.Dir(userFile), 0700))
	const custom = "void  untouched(){}\n"
	require.NoError(t, os.WriteFile(userFile, []byte(custom), 0600))
	_, err = (&dartLanguageHost{exec: dart}).GeneratePackage(t.Context(), &pulumirpc.GeneratePackageRequest{
		Directory: target, Schema: `{"name":"sample","version":"1.0.0","resources":{"sample:index:Pet":{"inputProperties":{"label":{"type":"string"}}}}}`,
	})
	require.NoError(t, err)
	bytes, err := os.ReadFile(userFile)
	require.NoError(t, err)
	require.Equal(t, custom, string(bytes))
	cmd := exec.CommandContext(t.Context(), dart, "format", "--language-version=3.13", "--output=none", "--set-exit-if-changed", filepath.Join(target, "lib", "src"))
	output, err := cmd.CombinedOutput()
	require.NoError(t, err, "%s", output)
}
