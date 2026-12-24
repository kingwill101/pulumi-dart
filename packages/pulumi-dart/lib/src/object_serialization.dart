/// Attempts to convert a generated Pulumi object class to its wire map.
///
/// Generated provider SDK object classes expose a `toMap()` method whose keys
/// use the provider wire format. Runtime serializers accept those objects where
/// a plain map is expected.
Map<String, dynamic>? tryPulumiObjectToMap(dynamic value) {
  try {
    final mapped = (value as dynamic).toMap();
    if (mapped is Map) {
      return mapped.cast<String, dynamic>();
    }
  } on NoSuchMethodError {
    return null;
  }
  return null;
}
