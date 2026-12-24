import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the usage plan.
enum UsagePlanType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  standard("Standard");

  static UsagePlanType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown UsagePlanType value: $value'),
  };
}
