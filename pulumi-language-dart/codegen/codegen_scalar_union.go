package codegen

// Preserve the existing wire field. Only expose a typed view when both
// alternatives have distinct, unambiguous Dart representations.
func scalarUnionType(left, right packageTypeSpec) packageTypeSpec {
	result := makePackageTypeSpec("dynamic", "dynamic")
	if left.Kind != "scalar" || right.Kind != "scalar" {
		return result
	}
	if right.DartType == "String" {
		left, right = right, left
	}
	if left.DartType == "String" {
		switch right.DartType {
		case "int":
			result.ScalarUnion = "StringOrInt"
		case "bool":
			result.ScalarUnion = "StringOrBool"
		}
	}
	return result
}

func primitiveUnionMember(t rawPropertyTypeSpec) bool {
	return t.Ref == "" && (t.Type == "boolean" || t.Type == "string" || t.Type == "integer")
}
