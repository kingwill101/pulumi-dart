import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each object's ACLs should be preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as ACL_DESTINATION_BUCKET_DEFAULT.
enum MetadataOptionsAcl(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aclUnspecified("ACL_UNSPECIFIED"),
  aclDestinationBucketDefault("ACL_DESTINATION_BUCKET_DEFAULT"),
  aclPreserve("ACL_PRESERVE");

  static MetadataOptionsAcl fromValue(String value) => switch (value) {
    "ACL_UNSPECIFIED" => .aclUnspecified,
    "ACL_DESTINATION_BUCKET_DEFAULT" => .aclDestinationBucketDefault,
    "ACL_PRESERVE" => .aclPreserve,
    _ => throw ArgumentError('Unknown MetadataOptionsAcl value: $value'),
  };
}
