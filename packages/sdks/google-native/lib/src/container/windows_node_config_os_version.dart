import 'package:pulumi/pulumi.dart' as pulumi;

/// OSVersion specifies the Windows node config to be used on the node
enum WindowsNodeConfigOsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  osVersionUnspecified("OS_VERSION_UNSPECIFIED"),
  osVersionLtsc2019("OS_VERSION_LTSC2019"),
  osVersionLtsc2022("OS_VERSION_LTSC2022");

  static WindowsNodeConfigOsVersion fromValue(String value) => switch (value) {
    "OS_VERSION_UNSPECIFIED" => .osVersionUnspecified,
    "OS_VERSION_LTSC2019" => .osVersionLtsc2019,
    "OS_VERSION_LTSC2022" => .osVersionLtsc2022,
    _ => throw ArgumentError(
      'Unknown WindowsNodeConfigOsVersion value: $value',
    ),
  };
}
