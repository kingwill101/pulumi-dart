package schemair

// A tagged union is available only when each local object has one wire tag.
type TaggedUnion struct {
	Key      string
	Variants []TaggedVariant
}

type TaggedVariant struct {
	Tag      string
	TypeName string
}

// CollectionLeaf returns the value type beneath any list or map wrappers.
func (t Type) CollectionLeaf() Type {
	for (t.Kind == "array" || t.Kind == "map") && t.ElementType != nil {
		t = *t.ElementType
	}
	return t
}
