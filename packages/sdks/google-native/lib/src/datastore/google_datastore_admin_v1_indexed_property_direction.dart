import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The indexed property's direction. Must not be DIRECTION_UNSPECIFIED.
enum GoogleDatastoreAdminV1IndexedPropertyDirection(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  directionUnspecified("DIRECTION_UNSPECIFIED"),
  ascending("ASCENDING"),
  descending("DESCENDING");

  static GoogleDatastoreAdminV1IndexedPropertyDirection fromValue(
    String value,
  ) => switch (value) {
    "DIRECTION_UNSPECIFIED" => .directionUnspecified,
    "ASCENDING" => .ascending,
    "DESCENDING" => .descending,
    _ => throw ArgumentError(
      'Unknown GoogleDatastoreAdminV1IndexedPropertyDirection value: $value',
    ),
  };
}
