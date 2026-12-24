package render

import (
	"fmt"
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
)

func Enum(declaration dartir.Enum) []byte {
	var b strings.Builder
	b.WriteString("import 'package:pulumi/pulumi.dart' as pulumi;\n\n")
	annotation := "@override"
	for _, value := range declaration.Values {
		if value.Name == "override" {
			b.WriteString("import 'dart:core' as core show override;\nimport 'dart:core';\n\n")
			annotation = "@core.override"
			break
		}
	}
	WriteDocComment(&b, "", declaration.Docs)
	fmt.Fprintf(&b, "enum %s(%s final %s wireValue) implements pulumi.PulumiEnum<%s> {\n", declaration.Name, annotation, declaration.UnderlyingType, declaration.UnderlyingType)
	for index, value := range declaration.Values {
		suffix := ","
		if index == len(declaration.Values)-1 {
			suffix = ";"
		}
		WriteDocComment(&b, "  ", value.Docs)
		fmt.Fprintf(&b, "  %s(%s)%s\n", value.Name, value.Literal, suffix)
	}
	b.WriteString("\n")
	fmt.Fprintf(&b, "  static %s fromValue(%s value) => switch (value) {\n", declaration.Name, declaration.UnderlyingType)
	seen := map[string]bool{}
	for _, value := range declaration.Values {
		// Duplicate wire values keep the first match, matching the previous
		// linear-search semantics; duplicate switch patterns would not compile.
		if seen[value.Literal] {
			continue
		}
		seen[value.Literal] = true
		fmt.Fprintf(&b, "    %s => .%s,\n", value.Literal, value.Name)
	}
	fmt.Fprintf(&b, "    _ => throw ArgumentError('Unknown %s value: $value'),\n", declaration.Name)
	b.WriteString("  };\n}\n")
	return []byte(b.String())
}
