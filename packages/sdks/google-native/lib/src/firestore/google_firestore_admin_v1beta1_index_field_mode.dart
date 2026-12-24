import 'package:pulumi/pulumi.dart' as pulumi;

/// The field's mode.
enum GoogleFirestoreAdminV1beta1IndexFieldMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  ascending("ASCENDING"),
  descending("DESCENDING"),
  arrayContains("ARRAY_CONTAINS");

  static GoogleFirestoreAdminV1beta1IndexFieldMode fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "ASCENDING" => .ascending,
        "DESCENDING" => .descending,
        "ARRAY_CONTAINS" => .arrayContains,
        _ => throw ArgumentError(
          'Unknown GoogleFirestoreAdminV1beta1IndexFieldMode value: $value',
        ),
      };
}
