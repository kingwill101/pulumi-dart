import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the CDC attribute mapping. Note: 'Advanced' mapping type is also saved as 'Derived'.
enum MappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  direct("Direct"),
  derived("Derived"),
  aggregate("Aggregate");

  static MappingType fromValue(String value) => switch (value) {
    "Direct" => .direct,
    "Derived" => .derived,
    "Aggregate" => .aggregate,
    _ => throw ArgumentError('Unknown MappingType value: $value'),
  };
}
