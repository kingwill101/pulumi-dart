package lower

import (
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/darttext"
	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func ObjectClass(spec schemair.ObjectClass, imports []dartir.Import, docsMacro string) dartir.ObjectClass {
	properties := make([]dartir.ObjectProperty, len(spec.Properties))
	for index, property := range spec.Properties {
		if spec.AllowMissingProperties {
			property.Required = false
		}
		properties[index] = dartir.ObjectProperty{
			NameLiteral:       darttext.StringLiteral(property.Name),
			FieldName:         property.FieldName,
			Docs:              property.Comment,
			FieldType:         ObjectPropertyType(spec, property),
			ConstructorDocs:   ConstructorParameterDocs(property),
			Required:          property.Required,
			DefaultExpression: property.DefaultExpression,
			ToMapExpression:   ObjectToMapExpression(spec, property),
			FromMapExpression: ObjectFromMapExpression(spec, property),
		}
	}
	return dartir.ObjectClass{
		Name:       spec.ClassName,
		Docs:       spec.Comment,
		DocsMacro:  docsMacro,
		Imports:    ensurePulumiImport(imports, properties),
		Properties: properties,
	}
}

// ensurePulumiImport guarantees the pulumi import when any emitted field
// type or conversion expression references `pulumi.`. Decode helpers are
// referenced even for plain map/list fields whose types carry no pulumi
// reference, so caller-side heuristics alone can miss the import.
func ensurePulumiImport(imports []dartir.Import, properties []dartir.ObjectProperty) []dartir.Import {
	for _, imported := range imports {
		if imported.URI == "package:pulumi/pulumi.dart" {
			return imports
		}
	}
	for _, property := range properties {
		for _, expr := range []string{property.FieldType, property.FromMapExpression, property.ToMapExpression, property.DefaultExpression} {
			if strings.Contains(expr, "pulumi.") {
				return append([]dartir.Import{{URI: "package:pulumi/pulumi.dart", Prefix: "pulumi"}}, imports...)
			}
		}
	}
	return imports
}
