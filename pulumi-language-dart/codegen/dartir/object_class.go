package dartir

type TaggedUnion struct {
	Name       string
	KeyLiteral string
	Variants   []TaggedVariant
}

type TaggedVariant struct {
	TagLiteral string
	TypeName   string
}

type ObjectClass struct {
	Unions     []TaggedUnion
	Name       string
	Docs       string
	DocsMacro  string
	Imports    []Import
	Properties []ObjectProperty
}

type ObjectProperty struct {
	UnionGetter       string
	NameLiteral       string
	FieldName         string
	Docs              string
	FieldType         string
	ConstructorDocs   string
	Required          bool
	DefaultExpression string
	ToMapExpression   string
	FromMapExpression string
}
