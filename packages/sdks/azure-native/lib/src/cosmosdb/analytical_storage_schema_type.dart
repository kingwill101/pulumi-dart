import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the types of schema for analytical storage.
enum AnalyticalStorageSchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWellDefined("WellDefined"),
  valueFullFidelity("FullFidelity");

  static AnalyticalStorageSchemaType fromValue(String value) => switch (value) {
    "WellDefined" => .valueWellDefined,
    "FullFidelity" => .valueFullFidelity,
    _ => throw ArgumentError(
      'Unknown AnalyticalStorageSchemaType value: $value',
    ),
  };
}
