import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates that this field supports operations on `array_value`s.
enum GoogleFirestoreAdminV1beta2IndexFieldArrayConfig(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  arrayConfigUnspecified("ARRAY_CONFIG_UNSPECIFIED"),
  contains("CONTAINS");

  static GoogleFirestoreAdminV1beta2IndexFieldArrayConfig fromValue(
    String value,
  ) => switch (value) {
    "ARRAY_CONFIG_UNSPECIFIED" => .arrayConfigUnspecified,
    "CONTAINS" => .contains,
    _ => throw ArgumentError(
      'Unknown GoogleFirestoreAdminV1beta2IndexFieldArrayConfig value: $value',
    ),
  };
}
