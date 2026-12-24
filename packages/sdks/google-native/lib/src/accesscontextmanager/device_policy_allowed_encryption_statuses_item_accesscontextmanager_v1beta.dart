import 'package:pulumi/pulumi.dart' as pulumi;

enum DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  encryptionUnspecified("ENCRYPTION_UNSPECIFIED"),
  encryptionUnsupported("ENCRYPTION_UNSUPPORTED"),
  unencrypted("UNENCRYPTED"),
  encrypted("ENCRYPTED");

  static DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta
  fromValue(String value) => switch (value) {
    "ENCRYPTION_UNSPECIFIED" => .encryptionUnspecified,
    "ENCRYPTION_UNSUPPORTED" => .encryptionUnsupported,
    "UNENCRYPTED" => .unencrypted,
    "ENCRYPTED" => .encrypted,
    _ => throw ArgumentError(
      'Unknown DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta value: $value',
    ),
  };
}
