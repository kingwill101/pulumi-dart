package render

import (
	"testing"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
	"github.com/stretchr/testify/assert"
)

func TestEnum(t *testing.T) {
	actual := Enum(dartir.Enum{Name: "Color", Docs: "A wire color.", UnderlyingType: "String", Values: []dartir.EnumValue{
		{Name: "red", Docs: "The red value.", Literal: "'red'"},
		{Name: "blue", Literal: "'blue'"},
	}})
	assert.Equal(t, "import 'package:pulumi/pulumi.dart' as pulumi;\n\n/// A wire color.\nenum Color(@override final String wireValue) implements pulumi.PulumiEnum<String> {\n  /// The red value.\n  red('red'),\n  blue('blue');\n\n  static Color fromValue(String value) => switch (value) {\n    'red' => .red,\n    'blue' => .blue,\n    _ => throw ArgumentError('Unknown Color value: $value'),\n  };\n}\n", string(actual))
}

func TestEnumWithOverrideMember(t *testing.T) {
	source := string(Enum(dartir.Enum{Name: "Mode", UnderlyingType: "String", Values: []dartir.EnumValue{{Name: "override", Literal: "'override'"}}}))
	assert.Contains(t, source, "import 'dart:core' as core show override;")
	assert.Contains(t, source, "enum Mode(@core.override final String wireValue)")
	assert.Contains(t, source, "'override' => .override")
}
