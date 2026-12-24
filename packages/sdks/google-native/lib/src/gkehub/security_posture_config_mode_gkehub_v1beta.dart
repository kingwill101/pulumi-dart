import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets which mode to use for Security Posture features.
enum SecurityPostureConfigModeGkehubV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  basic("BASIC");

  static SecurityPostureConfigModeGkehubV1beta fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "DISABLED" => .disabled,
        "BASIC" => .basic,
        _ => throw ArgumentError(
          'Unknown SecurityPostureConfigModeGkehubV1beta value: $value',
        ),
      };
}
