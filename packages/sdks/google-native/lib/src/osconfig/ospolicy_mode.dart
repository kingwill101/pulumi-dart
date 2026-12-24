import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Policy mode
enum OSPolicyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  validation("VALIDATION"),
  enforcement("ENFORCEMENT");

  static OSPolicyMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "VALIDATION" => .validation,
    "ENFORCEMENT" => .enforcement,
    _ => throw ArgumentError('Unknown OSPolicyMode value: $value'),
  };
}
