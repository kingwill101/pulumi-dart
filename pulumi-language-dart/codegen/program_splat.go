package codegen

import (
	"fmt"

	"github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model"
)

func (lowerer programLowerer) splatExpression(expression *model.SplatExpression) (string, error) {
	source, err := lowerer.expression(expression.Source)
	if err != nil {
		return "", fmt.Errorf("source: %w", err)
	}
	old, existed := lowerer.names[""]
	lowerer.names[""] = "item"
	oldTyped, hadTyped := lowerer.typedObjectNames["item"]
	if dartModelTypeIsTypedObject(expression.Item.VariableType) || collectionElementIsTypedObject(expression.Source.Type()) {
		lowerer.typedObjectNames["item"] = true
	}
	defer func() {
		restoreProgramName(lowerer.names, "", old, existed)
		if hadTyped {
			lowerer.typedObjectNames["item"] = oldTyped
		} else {
			delete(lowerer.typedObjectNames, "item")
		}
	}()
	each, err := lowerer.expression(expression.Each)
	if err != nil {
		return "", fmt.Errorf("each: %w", err)
	}
	sourceType := expression.Source.Type()
	sourceIsValue := expression.SourceIsValue()
	sourceIsOptional := model.IsOptionalType(resolveDartModelType(sourceType))
	if model.ContainsOutputs(sourceType) {
		if sourceIsValue {
			if sourceIsOptional {
				return "pulumi.output(" + source + ").apply((item) => item == null ? <dynamic>[] : [" + each + "])", nil
			}
			return "pulumi.output(" + source + ").apply((item) => [" + each + "])", nil
		}
		items := "items"
		if sourceIsOptional {
			items = "(items ?? const [])"
		}
		return "pulumi.output(" + source + ").apply((items) => [for (final item in " + items + ") " + each + "])", nil
	}
	if sourceIsValue {
		if sourceIsOptional {
			return "(() { final item = " + source + "; return item == null ? <dynamic>[] : [" + each + "]; })()", nil
		}
		return "(() { final item = " + source + "; return [" + each + "]; })()", nil
	}
	items := source
	if sourceIsOptional {
		items = "(" + source + " ?? const [])"
	}
	return "[for (final item in " + items + ") " + each + "]", nil
}
