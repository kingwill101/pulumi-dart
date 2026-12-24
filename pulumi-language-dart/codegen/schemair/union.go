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
