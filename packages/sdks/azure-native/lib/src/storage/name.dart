import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the policy. The valid value is AccessTimeTracking. This field is currently read only
enum Name(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccessTimeTracking("AccessTimeTracking");

  static Name fromValue(String value) => switch (value) {
    "AccessTimeTracking" => .valueAccessTimeTracking,
    _ => throw ArgumentError('Unknown Name value: $value'),
  };
}
