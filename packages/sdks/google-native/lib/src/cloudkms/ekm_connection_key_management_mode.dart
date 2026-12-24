import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Describes who can perform control plane operations on the EKM. If unset, this defaults to MANUAL.
enum EkmConnectionKeyManagementMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyManagementModeUnspecified("KEY_MANAGEMENT_MODE_UNSPECIFIED"),
  manual("MANUAL"),
  cloudKms("CLOUD_KMS");

  static EkmConnectionKeyManagementMode fromValue(String value) =>
      switch (value) {
        "KEY_MANAGEMENT_MODE_UNSPECIFIED" => .keyManagementModeUnspecified,
        "MANUAL" => .manual,
        "CLOUD_KMS" => .cloudKms,
        _ => throw ArgumentError(
          'Unknown EkmConnectionKeyManagementMode value: $value',
        ),
      };
}
