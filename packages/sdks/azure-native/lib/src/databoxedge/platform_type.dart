import 'package:pulumi/pulumi.dart' as pulumi;

/// Host OS supported by the Kubernetes role.
enum PlatformType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static PlatformType fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown PlatformType value: $value'),
  };
}
