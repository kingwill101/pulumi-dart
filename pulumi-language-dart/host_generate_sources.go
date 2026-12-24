package main

import (
	"context"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen"
)

func (host *dartLanguageHost) writeGeneratedSources(
	ctx context.Context,
	directory string,
	packageName string,
	spec *codegen.PackageSchema,
	record func(string),
) error {
	libDirectory := filepath.Join(directory, "lib")
	generated, err := codegen.GeneratePackage(codegen.PackageInput{
		Schema: spec, PackageName: packageName, SDKLibraryName: packageName + "_sdk",
	})
	if err != nil {
		return fmt.Errorf("failed to generate Dart package: %w", err)
	}
	// Stage the SDK so formatting cannot touch hand-written files in lib.
	stage, err := os.MkdirTemp(directory, ".dart-sdk-gen-")
	if err != nil {
		return err
	}
	defer os.RemoveAll(stage)
	for _, file := range generated.Files {
		outputPath, err := codegen.SafeOutputPath(stage, filepath.FromSlash(file.Path))
		if err != nil {
			return fmt.Errorf("invalid generated Dart source path %q: %w", file.Path, err)
		}
		if err := writeGeneratedFile(outputPath, file.Contents); err != nil {
			return fmt.Errorf("failed to write generated Dart source file %s: %w", file.Path, err)
		}
	}
	if host.exec != "" {
		// The package may not have a package_config yet.
		cmd := exec.CommandContext(ctx, host.exec, "format", "--language-version=3.13", "--show=none", "--summary=none", stage)
		if output, err := cmd.CombinedOutput(); err != nil {
			return fmt.Errorf("format generated Dart SDK: %w: %s", err, output)
		}
	}
	for _, file := range generated.Files {
		path := filepath.FromSlash(file.Path)
		outputPath := filepath.Join(libDirectory, path)
		if err := os.MkdirAll(filepath.Dir(outputPath), 0o700); err != nil {
			return err
		}
		if err := os.Rename(filepath.Join(stage, path), outputPath); err != nil {
			return fmt.Errorf("install generated source %s: %w", path, err)
		}
		record(outputPath)
	}
	return nil
}
