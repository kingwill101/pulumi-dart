import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SimpleCriterionKeyForJob(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCCOUNTID("ACCOUNT_ID"),
  s3BUCKETEFFECTIVEPERMISSION("S3_BUCKET_EFFECTIVE_PERMISSION"),
  s3BUCKETNAME("S3_BUCKET_NAME"),
  s3BUCKETSHAREDACCESS("S3_BUCKET_SHARED_ACCESS");

  static SimpleCriterionKeyForJob fromValue(String value) => switch (value) {
    "ACCOUNT_ID" => .aCCOUNTID,
    "S3_BUCKET_EFFECTIVE_PERMISSION" => .s3BUCKETEFFECTIVEPERMISSION,
    "S3_BUCKET_NAME" => .s3BUCKETNAME,
    "S3_BUCKET_SHARED_ACCESS" => .s3BUCKETSHAREDACCESS,
    _ => throw ArgumentError('Unknown SimpleCriterionKeyForJob value: $value'),
  };
}
