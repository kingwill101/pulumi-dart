package codegen

// Preserve the existing wire field. Only expose a typed view when both
// alternatives have distinct, unambiguous Dart representations.
func binaryUnionType(left, right packageTypeSpec) packageTypeSpec {
	result := makePackageTypeSpec("dynamic", "dynamic")
	if left.Kind != "scalar" || right.Kind != "scalar" {
		if a, b := wireShape(left), wireShape(right); a != 0 && b != 0 && a != b {
			if a > b {
				left, right = right, left
			}
			result.WirePair = &[2]packageTypeSpec{left, right}
		}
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

// Order primitive alternatives before maps and lists so reversing oneOf
// members does not change the API. Object and map share a wire shape.
func wireShape(t packageTypeSpec) int {
	if t.IsExternalRef {
		return 0
	}
	switch t.Kind {
	case "scalar":
		switch t.DartType {
		case "String":
			return 1
		case "bool":
			return 2
		}
	case "object":
		if t.ReferenceType != "" {
			return 3
		}
	case "map", "array":
		if t.ElementType == nil || t.ElementType.IsExternalRef {
			return 0
		}
		e := t.ElementType
		if e.Kind != "scalar" && !(e.Kind == "object" && e.ReferenceType != "") && !(t.Kind == "array" && e.Kind == "dynamic") {
			return 0
		}
		if t.Kind == "map" {
			return 3
		}
		return 4
	}
	return 0
}
