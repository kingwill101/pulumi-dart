import 'package:pulumi/pulumi.dart' as pulumi;

/// The support status for this SDK version.
enum SdkVersionSdkSupportStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  supported("SUPPORTED"),
  stale("STALE"),
  deprecated("DEPRECATED"),
  unsupported("UNSUPPORTED");

  static SdkVersionSdkSupportStatus fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "SUPPORTED" => .supported,
    "STALE" => .stale,
    "DEPRECATED" => .deprecated,
    "UNSUPPORTED" => .unsupported,
    _ => throw ArgumentError(
      'Unknown SdkVersionSdkSupportStatus value: $value',
    ),
  };
}
