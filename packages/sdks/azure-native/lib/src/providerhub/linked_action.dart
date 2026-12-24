import 'package:pulumi/pulumi.dart' as pulumi;

/// The linked action.
enum LinkedAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  blocked("Blocked"),
  validate("Validate"),
  enabled("Enabled");

  static LinkedAction fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Blocked" => .blocked,
    "Validate" => .validate,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown LinkedAction value: $value'),
  };
}
