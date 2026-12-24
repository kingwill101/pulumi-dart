import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the nodes operating system (default: LINUX).
enum BareMetalNodePoolConfigOperatingSystem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  operatingSystemUnspecified("OPERATING_SYSTEM_UNSPECIFIED"),
  linux("LINUX");

  static BareMetalNodePoolConfigOperatingSystem fromValue(String value) =>
      switch (value) {
        "OPERATING_SYSTEM_UNSPECIFIED" => .operatingSystemUnspecified,
        "LINUX" => .linux,
        _ => throw ArgumentError(
          'Unknown BareMetalNodePoolConfigOperatingSystem value: $value',
        ),
      };
}
