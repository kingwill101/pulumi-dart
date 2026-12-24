package render

import (
	"fmt"
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
)

func writeTaggedUnion(b *strings.Builder, union dartir.TaggedUnion) {
	fmt.Fprintf(b, "\n/// Typed variants selected by the %s wire property.\n", union.KeyLiteral)
	fmt.Fprintf(b, "sealed class %s implements pulumi.Input<Map<String, dynamic>> {\n  const new();\n\n", union.Name)
	b.WriteString("  Map<String, dynamic> toMap();\n\n")
	b.WriteString("  @override\n  pulumi.Output<Map<String, dynamic>> toOutput() => pulumi.Output.create(toMap());\n\n")
	fmt.Fprintf(b, "  factory fromValue(dynamic value) => switch (value) {\n    %s item => item,\n", union.Name)
	for _, v := range union.Variants {
		fmt.Fprintf(b, "    %s item => %sAs%s(item),\n", v.TypeName, union.Name, v.TypeName)
	}
	fmt.Fprintf(b, "    Map map => pulumi.decodeObject(map, %s.fromMap),\n    _ => throw FormatException('Invalid %s value'),\n  };\n\n", union.Name, union.Name)
	fmt.Fprintf(b, "  factory fromMap(Map<String, dynamic> map) => switch (map[%s]) {\n", union.KeyLiteral)
	for _, v := range union.Variants {
		fmt.Fprintf(b, "    %s => %sAs%s(%s.fromMap(map)),\n", v.TagLiteral, union.Name, v.TypeName, v.TypeName)
	}
	fmt.Fprintf(b, "    _ => throw FormatException('Unknown %s discriminator'),\n  };\n}\n", union.Name)
	for _, v := range union.Variants {
		fmt.Fprintf(b, "\nfinal class const %sAs%s(final %s value) extends %s {\n", union.Name, v.TypeName, v.TypeName, union.Name)
		fmt.Fprintf(b, "  @override\n  Map<String, dynamic> toMap() => {%s: %s, ...value.toMap()};\n}\n", union.KeyLiteral, v.TagLiteral)
	}
}
