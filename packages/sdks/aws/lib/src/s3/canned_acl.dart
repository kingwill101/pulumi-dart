import 'package:pulumi/pulumi.dart' as pulumi;

/// See https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl
enum CannedAcl(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  private("private"),
  publicRead("public-read"),
  publicReadWrite("public-read-write"),
  awsExecRead("aws-exec-read"),
  authenticatedRead("authenticated-read"),
  bucketOwnerRead("bucket-owner-read"),
  bucketOwnerFullControl("bucket-owner-full-control"),
  logDeliveryWrite("log-delivery-write");

  static CannedAcl fromValue(String value) => switch (value) {
    "private" => .private,
    "public-read" => .publicRead,
    "public-read-write" => .publicReadWrite,
    "aws-exec-read" => .awsExecRead,
    "authenticated-read" => .authenticatedRead,
    "bucket-owner-read" => .bucketOwnerRead,
    "bucket-owner-full-control" => .bucketOwnerFullControl,
    "log-delivery-write" => .logDeliveryWrite,
    _ => throw ArgumentError('Unknown CannedAcl value: $value'),
  };
}
