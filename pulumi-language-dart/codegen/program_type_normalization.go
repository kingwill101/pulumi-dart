package codegen

import (
	"github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model"
	"github.com/pulumi/pulumi/pkg/v3/codegen/pcl"
	"github.com/pulumi/pulumi/pkg/v3/codegen/schema"
)

// resolveDartModelType peels output wrappers and constant literal types off a
// PCL type so codegen can reason about the value type it represents.
func resolveDartModelType(typ model.Type) model.Type {
	for {
		typ = model.ResolveOutputs(typ)
		constant, ok := typ.(*model.ConstType)
		if !ok {
			return typ
		}
		typ = constant.Type
	}
}

// unwrapDartOptionalType removes an option(T) union if present.
func unwrapDartOptionalType(typ model.Type) model.Type {
	typ = resolveDartModelType(typ)
	for {
		union, ok := typ.(*model.UnionType)
		if !ok || len(union.ElementTypes) != 2 {
			return typ
		}
		noneIndex := -1
		for index, element := range union.ElementTypes {
			if resolveDartModelType(element) == model.NoneType {
				noneIndex = index
			}
		}
		if noneIndex == -1 {
			return typ
		}
		typ = resolveDartModelType(union.ElementTypes[1-noneIndex])
	}
}

func dartModelTypeIsTypedObject(typ model.Type) bool {
	typ = unwrapDartOptionalType(typ)
	schemaType, ok := pcl.GetSchemaForType(typ)
	if !ok {
		return false
	}
	switch value := schemaType.(type) {
	case *schema.ResourceType:
		return true
	case *schema.ObjectType:
		return value.Token != ""
	default:
		return false
	}
}
