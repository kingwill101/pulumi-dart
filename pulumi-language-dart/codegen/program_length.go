package codegen

import (
	"fmt"

	"github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model"
)

func lowerLengthBuiltin(expression *model.FunctionCallExpression, arguments []string) (string, error) {
	if len(arguments) != 1 {
		return "", fmt.Errorf("length expects one argument")
	}
	argType := resolveDartModelType(expression.Args[0].Type())
	containsOutputs := model.ContainsOutputs(expression.Args[0].Type())
	if unwrapDartOptionalType(argType) == model.StringType {
		if containsOutputs {
			return "pulumi.output(" + arguments[0] + ").apply<int>((value) => pulumi.stringLength(value.toString()))", nil
		}
		return "pulumi.stringLength(" + arguments[0] + ")", nil
	}
	typedObject := dartModelTypeIsTypedObject(argType)
	if containsOutputs {
		if typedObject {
			return "pulumi.output(" + arguments[0] + ").apply<int>((value) => value.toMap().length)", nil
		}
		return "pulumi.output(" + arguments[0] + ").apply<int>((value) => (value as dynamic).length as int)", nil
	}
	if typedObject {
		return "(" + arguments[0] + ").toMap().length", nil
	}
	return "(" + arguments[0] + ").length", nil
}
