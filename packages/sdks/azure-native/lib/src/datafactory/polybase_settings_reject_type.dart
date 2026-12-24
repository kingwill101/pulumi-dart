import 'package:pulumi/pulumi.dart' as pulumi;

/// Reject type.
enum PolybaseSettingsRejectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value("value"),
  percentage("percentage");

  static PolybaseSettingsRejectType fromValue(String value) => switch (value) {
    "value" => .value,
    "percentage" => .percentage,
    _ => throw ArgumentError(
      'Unknown PolybaseSettingsRejectType value: $value',
    ),
  };
}
