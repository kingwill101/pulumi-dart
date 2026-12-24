import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. Only applicable for Vertex AI Feature Store (Legacy). Type of Feature value.
enum FeatureGroupFeatureValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTypeUnspecified("VALUE_TYPE_UNSPECIFIED"),
  bool_("BOOL"),
  boolArray("BOOL_ARRAY"),
  double_("DOUBLE"),
  doubleArray("DOUBLE_ARRAY"),
  int64("INT64"),
  int64Array("INT64_ARRAY"),
  string_("STRING"),
  stringArray("STRING_ARRAY"),
  bytes("BYTES");

  static FeatureGroupFeatureValueType fromValue(String value) =>
      switch (value) {
        "VALUE_TYPE_UNSPECIFIED" => .valueTypeUnspecified,
        "BOOL" => .bool_,
        "BOOL_ARRAY" => .boolArray,
        "DOUBLE" => .double_,
        "DOUBLE_ARRAY" => .doubleArray,
        "INT64" => .int64,
        "INT64_ARRAY" => .int64Array,
        "STRING" => .string_,
        "STRING_ARRAY" => .stringArray,
        "BYTES" => .bytes,
        _ => throw ArgumentError(
          'Unknown FeatureGroupFeatureValueType value: $value',
        ),
      };
}
