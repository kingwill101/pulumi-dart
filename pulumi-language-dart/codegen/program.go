package codegen

import (
	"sort"

	"github.com/pulumi/pulumi/pkg/v3/codegen/pcl"
)

// DartProgramArtifact is generated Dart source and the provider packages that
// source actually imports. Source is the stack library (`lib/stack.dart`);
// Entrypoint is the `bin/main.dart` shim that runs it.
type DartProgramArtifact struct {
	Source     []byte
	Entrypoint []byte
	Packages   []string
}

// GenerateDartProgramArtifact lowers a bound PCL program and reports the
// package dependencies discovered during lowering.
func GenerateDartProgramArtifact(program *pcl.Program) (DartProgramArtifact, error) {
	lowered, err := lowerDartProgram(program)
	if err != nil {
		return DartProgramArtifact{}, err
	}
	packages := map[string]struct{}{}
	for _, resource := range lowered.Resources {
		if resource.Package != "" {
			packages[resource.Package] = struct{}{}
		}
	}
	for _, imported := range lowered.Imports {
		if imported.Package != "" {
			packages[imported.Package] = struct{}{}
		}
	}
	for _, component := range lowered.Components {
		for _, resource := range component.Program.Resources {
			if resource.Package != "" {
				packages[resource.Package] = struct{}{}
			}
		}
		for _, imported := range component.Program.Imports {
			if imported.Package != "" {
				packages[imported.Package] = struct{}{}
			}
		}
	}
	packageNames := make([]string, 0, len(packages))
	for name := range packages {
		packageNames = append(packageNames, name)
	}
	sort.Strings(packageNames)
	return DartProgramArtifact{
		Source:     renderDartStackLibrary(lowered),
		Entrypoint: renderDartProgramEntrypoint(lowered),
		Packages:   packageNames,
	}, nil
}
