import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether Amazon S3 replicates objects created with server-side encryption using an AWS KMS key stored in AWS Key Management Service.
enum SseKmsEncryptedObjectsStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static SseKmsEncryptedObjectsStatus fromValue(String value) =>
      switch (value) {
        "Disabled" => .disabled,
        "Enabled" => .enabled,
        _ => throw ArgumentError(
          'Unknown SseKmsEncryptedObjectsStatus value: $value',
        ),
      };
}
