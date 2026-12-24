import 'package:pulumi/pulumi.dart' as pulumi;

/// S3 Intelligent-Tiering access tier. See [Storage class for automatically optimizing frequently and infrequently accessed objects](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage-class-intro.html#sc-dynamic-data-access) for a list of access tiers in the S3 Intelligent-Tiering storage class.
enum TieringAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aRCHIVEACCESS("ARCHIVE_ACCESS"),
  dEEPARCHIVEACCESS("DEEP_ARCHIVE_ACCESS");

  static TieringAccessTier fromValue(String value) => switch (value) {
    "ARCHIVE_ACCESS" => .aRCHIVEACCESS,
    "DEEP_ARCHIVE_ACCESS" => .dEEPARCHIVEACCESS,
    _ => throw ArgumentError('Unknown TieringAccessTier value: $value'),
  };
}
