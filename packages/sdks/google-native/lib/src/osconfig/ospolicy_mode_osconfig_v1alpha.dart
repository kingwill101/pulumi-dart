import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Policy mode
enum OSPolicyModeOsconfigV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  validation("VALIDATION"),
  enforcement("ENFORCEMENT");

  static OSPolicyModeOsconfigV1alpha fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "VALIDATION" => .validation,
    "ENFORCEMENT" => .enforcement,
    _ => throw ArgumentError(
      'Unknown OSPolicyModeOsconfigV1alpha value: $value',
    ),
  };
}
