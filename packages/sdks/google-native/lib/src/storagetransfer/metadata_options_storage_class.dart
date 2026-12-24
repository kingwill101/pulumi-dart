import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the storage class to set on objects being transferred to Google Cloud Storage buckets. If unspecified, the default behavior is the same as STORAGE_CLASS_DESTINATION_BUCKET_DEFAULT.
enum MetadataOptionsStorageClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageClassUnspecified("STORAGE_CLASS_UNSPECIFIED"),
  storageClassDestinationBucketDefault(
    "STORAGE_CLASS_DESTINATION_BUCKET_DEFAULT",
  ),
  storageClassPreserve("STORAGE_CLASS_PRESERVE"),
  storageClassStandard("STORAGE_CLASS_STANDARD"),
  storageClassNearline("STORAGE_CLASS_NEARLINE"),
  storageClassColdline("STORAGE_CLASS_COLDLINE"),
  storageClassArchive("STORAGE_CLASS_ARCHIVE");

  static MetadataOptionsStorageClass fromValue(String value) => switch (value) {
    "STORAGE_CLASS_UNSPECIFIED" => .storageClassUnspecified,
    "STORAGE_CLASS_DESTINATION_BUCKET_DEFAULT" =>
      .storageClassDestinationBucketDefault,
    "STORAGE_CLASS_PRESERVE" => .storageClassPreserve,
    "STORAGE_CLASS_STANDARD" => .storageClassStandard,
    "STORAGE_CLASS_NEARLINE" => .storageClassNearline,
    "STORAGE_CLASS_COLDLINE" => .storageClassColdline,
    "STORAGE_CLASS_ARCHIVE" => .storageClassArchive,
    _ => throw ArgumentError(
      'Unknown MetadataOptionsStorageClass value: $value',
    ),
  };
}
