package render

import (
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/dartir"
)

func writeScalarGetters(b *strings.Builder, properties []dartir.ObjectProperty) {
	for _, p := range properties {
		if p.ScalarGetter != "" {
			b.WriteString("  /// Typed view of [" + p.FieldName + "].\n  " + p.ScalarGetter + "\n\n")
		}
	}
}
