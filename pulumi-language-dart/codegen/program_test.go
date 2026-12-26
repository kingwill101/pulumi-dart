package codegen

import (
	"math"
	"testing"

	"github.com/hashicorp/hcl/v2/hclsyntax"
	"github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model"
	"github.com/pulumi/pulumi/pkg/v3/codegen/pcl"
	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
	"github.com/zclconf/go-cty/cty"
)

func TestRenderDartProgramSplitsStackAndEntrypoint(t *testing.T) {
	t.Parallel()

	stack := string(renderDartStackLibrary(dartProgram{}))
	assert.Contains(t, stack, "class GeneratedStack extends pulumi.Stack")
	assert.NotContains(t, stack, "Future<void> main()")

	syncEntrypoint := string(renderDartProgramEntrypoint(dartProgram{}))
	assert.Contains(t, syncEntrypoint, "import '../lib/stack.dart';")
	assert.Contains(t, syncEntrypoint, "await pulumi.Deployment.runOrThrow(() => GeneratedStack());")

	asyncEntrypoint := string(renderDartProgramEntrypoint(dartProgram{NeedsAsyncInitialization: true}))
	assert.Contains(t, asyncEntrypoint, "await stack.initialize();")
}

func TestGenerateDartProgramBooleanOutput(t *testing.T) {
	t.Parallel()

	program := &pcl.Program{Nodes: []pcl.Node{
		&pcl.OutputVariable{
			Value: &model.LiteralValueExpression{Value: cty.True},
		},
	}}
	// OutputVariable's names are populated by the PCL binder, so exercise the
	// renderer separately here and leave binding coverage to conformance tests.
	result, err := lowerDartProgramExpression(program.Nodes[0].(*pcl.OutputVariable).Value)
	require.NoError(t, err)
	assert.Equal(t, "true", result)
}

func TestLowerDartProgramIntegralNumberAvoidsDoubleLiteral(t *testing.T) {
	t.Parallel()

	result, err := lowerDartProgramExpression(&model.LiteralValueExpression{
		Value: cty.NumberFloatVal(1234567890),
	})
	require.NoError(t, err)
	assert.Equal(t, "1234567890", result)
}

func TestLowerDartProgramIntegralNumberOutsideInt64UsesDoubleLiteral(t *testing.T) {
	t.Parallel()

	result, err := lowerDartProgramExpression(&model.LiteralValueExpression{
		Value: cty.NumberFloatVal(math.MaxFloat64),
	})
	require.NoError(t, err)
	assert.Equal(t, "1.7976931348623157e+308", result)
}

func TestLowerDartProgramExpressionOperators(t *testing.T) {
	t.Parallel()

	expression := &model.BinaryOpExpression{
		LeftOperand:  &model.LiteralValueExpression{Value: cty.NumberIntVal(40)},
		Operation:    hclsyntax.OpAdd,
		RightOperand: &model.LiteralValueExpression{Value: cty.NumberIntVal(2)},
	}
	result, err := lowerDartProgramExpression(expression)
	require.NoError(t, err)
	assert.Equal(t, "(40 + 2)", result)
}

func TestLowerDartProgramInterpolatedTemplate(t *testing.T) {
	t.Parallel()

	expression := &model.TemplateExpression{Parts: []model.Expression{
		&model.LiteralValueExpression{Value: cty.StringVal("answer: ")},
		&model.LiteralValueExpression{Value: cty.NumberIntVal(42)},
	}}
	result, err := lowerDartProgramExpression(expression)
	require.NoError(t, err)
	assert.Equal(t, "'answer: ' + (42).toString()", result)
}

func TestLowerDartProgramLengthCall(t *testing.T) {
	t.Parallel()

	expression := &model.FunctionCallExpression{
		Name: "length",
		Args: []model.Expression{&model.TupleConsExpression{Expressions: []model.Expression{
			&model.LiteralValueExpression{Value: cty.StringVal("one")},
			&model.LiteralValueExpression{Value: cty.StringVal("two")},
		}}},
	}
	result, err := lowerDartProgramExpression(expression)
	require.NoError(t, err)
	assert.Equal(t, "(['one', 'two']).length", result)
}

func TestLowerDartProgramIndexExpression(t *testing.T) {
	t.Parallel()

	expression := &model.IndexExpression{
		Collection: &model.ObjectConsExpression{Items: []model.ObjectConsItem{{
			Key:   &model.LiteralValueExpression{Value: cty.StringVal("answer")},
			Value: &model.LiteralValueExpression{Value: cty.NumberIntVal(42)},
		}}},
		Key: &model.LiteralValueExpression{Value: cty.StringVal("answer")},
	}
	result, err := lowerDartProgramExpression(expression)
	require.NoError(t, err)
	assert.Equal(t, "pulumi.indexValue({'answer': 42}, 'answer')", result)
}

func TestLowerDartProgramConditionalExpression(t *testing.T) {
	t.Parallel()

	expression := &model.ConditionalExpression{
		Condition:   &model.LiteralValueExpression{Value: cty.True},
		TrueResult:  &model.LiteralValueExpression{Value: cty.StringVal("yes")},
		FalseResult: &model.LiteralValueExpression{Value: cty.StringVal("no")},
	}
	result, err := lowerDartProgramExpression(expression)
	require.NoError(t, err)
	assert.Equal(t, "(true ? 'yes' : 'no')", result)
}
