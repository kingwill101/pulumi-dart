package codegen

import (
	"sort"
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/lower"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/render"
)

func generatedObjectClassFile(
	objectClass packageObjectClassSpec,
	filePath string,
	typeFilesByName map[string][]generatedTypeFile,
) []byte {
	imports := []dartir.Import{}
	hasUnion := false

	internalImports := map[string]struct{}{}
	refs := referencedTypesFromProperties(objectClass.Properties)
	for _, property := range objectClass.Properties {
		leaf := property.TypeSpec.CollectionLeaf()
		if pair := leaf.WirePair; pair != nil {
			hasUnion = true
			for _, member := range pair {
				if member.ElementType != nil {
					member = *member.ElementType
				}
				if member.ReferenceType != "" {
					refs = append(refs, member.ReferenceType)
				}
			}
		}
		if union := leaf.TaggedUnion; union != nil {
			hasUnion = true
			for _, variant := range union.Variants {
				refs = append(refs, variant.TypeName)
			}
		}
	}
	if hasUnion || objectClass.UsesInputTypes || objectClassNeedsObjectHelpers(objectClass) {
		imports = append(imports, dartir.Import{URI: "package:pulumi/pulumi.dart", Prefix: "pulumi"})
	}
	for _, ref := range refs {
		if ref == objectClass.ClassName {
			continue
		}
		if path, ok := resolveTypeFilePath(typeFilesByName, ref, objectClass.ModulePath); ok {
			internalImports[relativeDartImportPath(filePath, path)] = struct{}{}
		}
	}
	importPaths := make([]string, 0, len(internalImports))
	for path := range internalImports {
		importPaths = append(importPaths, path)
	}
	sort.Strings(importPaths)
	for _, path := range importPaths {
		imports = append(imports, dartir.Import{URI: path})
	}
	externalImports := externalImportsFromProperties(objectClass.Properties)
	externalImportPaths := make([]string, 0, len(externalImports))
	for path := range externalImports {
		externalImportPaths = append(externalImportPaths, path)
	}
	sort.Strings(externalImportPaths)
	for _, path := range externalImportPaths {
		imports = append(imports, dartir.Import{URI: path, Prefix: externalImports[path]})
	}

	docsMacro := ""
	if strings.HasSuffix(objectClass.ClassName, "Args") {
		docsMacro = argsClassDocMacroName(objectClass.ModulePath, objectClass.ClassName)
	}
	return render.ObjectClass(lower.ObjectClass(objectClass, imports, docsMacro))
}

func generatedEnumFile(enumSpec packageEnumSpec) []byte {
	return render.Enum(lower.Enum(enumSpec))
}
