package codegen

import (
	"fmt"
)

func directReferenceInfo(typeSpec packageTypeSpec) (referenceKind string, referenceType string, referenceWireType string) {
	switch typeSpec.Kind {
	case "enum":
		return "enum", typeSpec.ReferenceType, typeSpec.ReferenceWireType
	case "object":
		return "object", typeSpec.ReferenceType, "Map<String, dynamic>"
	default:
		return "", "", ""
	}
}

func makePackageTypeSpec(kind, dartType string) packageTypeSpec {
	return packageTypeSpec{
		Kind:     kind,
		DartType: dartType,
	}
}

func dartTypeSpecFromRawPropertyType(
	typ rawPropertyTypeSpec,
	namedTypeRefs map[string]packageNamedTypeRef,
	useReferenceTypes bool,
	externalRefs *externalRefResolver,
) packageTypeSpec {
	if typ.Ref != "" {
		return rawReferenceTypeSpec(typ.Ref, namedTypeRefs, useReferenceTypes, externalRefs)
	}

	if d := typ.Discriminator; useReferenceTypes && d != nil {
		tokens := make([]string, len(typ.OneOf))
		for i, t := range typ.OneOf {
			tokens[i] = rawRefToken(t.Ref)
		}
		if tagged := taggedObjectUnion(d.PropertyName, d.Mapping, tokens, namedTypeRefs); tagged != nil {
			return packageTypeSpec{Kind: "dynamic", DartType: "dynamic", TaggedUnion: tagged}
		}
	}
	if useReferenceTypes && len(typ.OneOf) == 2 && typ.Discriminator == nil &&
		primitiveUnionMember(typ.OneOf[0]) && primitiveUnionMember(typ.OneOf[1]) {
		left := dartTypeSpecFromRawPropertyType(typ.OneOf[0], namedTypeRefs, true, externalRefs)
		right := dartTypeSpecFromRawPropertyType(typ.OneOf[1], namedTypeRefs, true, externalRefs)
		if result := scalarUnionType(left, right); result.ScalarUnion != "" {
			return result
		}
	}
	switch typ.Type {
	case "boolean":
		return makePackageTypeSpec("scalar", "bool")
	case "integer":
		return makePackageTypeSpec("scalar", "int")
	case "number":
		return makePackageTypeSpec("scalar", "double")
	case "string":
		return makePackageTypeSpec("scalar", "String")
	case "array":
		elementSpec := makePackageTypeSpec("dynamic", "dynamic")
		if typ.Items != nil {
			elementSpec = dartTypeSpecFromRawPropertyType(*typ.Items, namedTypeRefs, useReferenceTypes, externalRefs)
		}
		return packageTypeSpec{
			Kind:        "array",
			DartType:    fmt.Sprintf("List<%s>", elementSpec.DartType),
			ElementType: &elementSpec,
		}
	case "object":
		if typ.AdditionalProperties != nil {
			valueSpec := dartTypeSpecFromRawPropertyType(*typ.AdditionalProperties, namedTypeRefs, useReferenceTypes, externalRefs)
			return packageTypeSpec{
				Kind:        "map",
				DartType:    fmt.Sprintf("Map<String, %s>", valueSpec.DartType),
				ElementType: &valueSpec,
			}
		}
		return makePackageTypeSpec("object", "Map<String, dynamic>")
	}

	for _, candidates := range [][]rawPropertyTypeSpec{typ.OneOf, typ.AnyOf} {
		if resolved, ok := commonRawUnionType(candidates, namedTypeRefs, useReferenceTypes, externalRefs); ok {
			return resolved
		}
	}
	return makePackageTypeSpec("dynamic", "dynamic")
}

func commonRawUnionType(candidates []rawPropertyTypeSpec, named map[string]packageNamedTypeRef, useRefs bool, external *externalRefResolver) (packageTypeSpec, bool) {
	var common *packageTypeSpec
	for _, candidate := range candidates {
		resolved := dartTypeSpecFromRawPropertyType(candidate, named, useRefs, external)
		if common == nil {
			common = &resolved
			continue
		}
		if common.DartType != resolved.DartType || common.Kind != resolved.Kind {
			return packageTypeSpec{}, false
		}
	}
	if common == nil {
		return packageTypeSpec{}, false
	}
	return *common, true
}
