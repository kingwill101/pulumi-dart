import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy assignment enforcement mode. Possible values are Default, DoNotEnforce, and Enroll
enum EnforcementMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueDoNotEnforce("DoNotEnforce"),
  valueEnroll("Enroll");

  static EnforcementMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "DoNotEnforce" => .valueDoNotEnforce,
    "Enroll" => .valueEnroll,
    _ => throw ArgumentError('Unknown EnforcementMode value: $value'),
  };
}
