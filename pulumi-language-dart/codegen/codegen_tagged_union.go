package codegen

import (
	"net/url"
	"sort"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

// Keep the wire field open for forward compatibility. Only emit a typed
// companion when the complete mapping is known and names are unambiguous.
func taggedObjectUnion(key string, mapping map[string]string, tokens []string, named map[string]packageNamedTypeRef) *schemair.TaggedUnion {
	if key == "" || len(tokens) < 2 || len(tokens) != len(mapping) {
		return nil
	}
	names := map[string]bool{}
	members := map[string]string{}
	for _, token := range tokens {
		ref, ok := named[token]
		if !ok || ref.Kind != "object" || !ref.UseReferenceType || ref.Name == "" || names[ref.Name] {
			return nil
		}
		names[ref.Name] = true
		members[token] = ref.Name
	}
	result := &schemair.TaggedUnion{Key: key}
	for tag, raw := range mapping {
		token, err := url.PathUnescape(rawRefToken(raw))
		if err != nil || members[token] == "" {
			return nil
		}
		result.Variants = append(result.Variants, schemair.TaggedVariant{Tag: tag, TypeName: members[token]})
		delete(members, token)
	}
	sort.Slice(result.Variants, func(i, j int) bool { return result.Variants[i].Tag < result.Variants[j].Tag })
	return result
}
