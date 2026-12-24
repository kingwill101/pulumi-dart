import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets which mode to use for Security Posture features.
enum SecurityPostureConfigMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  basic("BASIC");

  static SecurityPostureConfigMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "DISABLED" => .disabled,
    "BASIC" => .basic,
    _ => throw ArgumentError('Unknown SecurityPostureConfigMode value: $value'),
  };
}
