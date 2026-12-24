package render

import (
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
)

func writeUnionGetters(b *strings.Builder, properties []dartir.ObjectProperty) {
	for _, p := range properties {
		if p.UnionGetter != "" {
			b.WriteString("  /// Typed view of [" + p.FieldName + "].\n  " + p.UnionGetter + "\n\n")
		}
	}
}
