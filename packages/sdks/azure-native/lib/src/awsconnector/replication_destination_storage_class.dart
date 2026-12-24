import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage class to use when replicating objects, such as S3 Standard or reduced redundancy. By default, Amazon S3 uses the storage class of the source object to create the object replica.  For valid values, see the ``StorageClass`` element of the [PUT Bucket replication](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTBucketPUTreplication.html) action in the *Amazon S3 API Reference*.
enum ReplicationDestinationStorageClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEEPARCHIVE("DEEP_ARCHIVE"),
  gLACIER("GLACIER"),
  gLACIERIR("GLACIER_IR"),
  iNTELLIGENTTIERING("INTELLIGENT_TIERING"),
  oNEZONEIA("ONEZONE_IA"),
  rEDUCEDREDUNDANCY("REDUCED_REDUNDANCY"),
  sTANDARD("STANDARD"),
  sTANDARDIA("STANDARD_IA");

  static ReplicationDestinationStorageClass fromValue(String value) =>
      switch (value) {
        "DEEP_ARCHIVE" => .dEEPARCHIVE,
        "GLACIER" => .gLACIER,
        "GLACIER_IR" => .gLACIERIR,
        "INTELLIGENT_TIERING" => .iNTELLIGENTTIERING,
        "ONEZONE_IA" => .oNEZONEIA,
        "REDUCED_REDUNDANCY" => .rEDUCEDREDUNDANCY,
        "STANDARD" => .sTANDARD,
        "STANDARD_IA" => .sTANDARDIA,
        _ => throw ArgumentError(
          'Unknown ReplicationDestinationStorageClass value: $value',
        ),
      };
}
