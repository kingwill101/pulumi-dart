import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each object's Cloud KMS customer-managed encryption key (CMEK) is preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as KMS_KEY_DESTINATION_BUCKET_DEFAULT.
enum MetadataOptionsKmsKey(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kmsKeyUnspecified("KMS_KEY_UNSPECIFIED"),
  kmsKeyDestinationBucketDefault("KMS_KEY_DESTINATION_BUCKET_DEFAULT"),
  kmsKeyPreserve("KMS_KEY_PRESERVE");

  static MetadataOptionsKmsKey fromValue(String value) => switch (value) {
    "KMS_KEY_UNSPECIFIED" => .kmsKeyUnspecified,
    "KMS_KEY_DESTINATION_BUCKET_DEFAULT" => .kmsKeyDestinationBucketDefault,
    "KMS_KEY_PRESERVE" => .kmsKeyPreserve,
    _ => throw ArgumentError('Unknown MetadataOptionsKmsKey value: $value'),
  };
}
