import 'package:pulumi/pulumi.dart' as pulumi;

/// InventoryConfigurationOptionalFields enum
enum InventoryConfigurationOptionalFields(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bucketKeyStatus("BucketKeyStatus"),
  checksumAlgorithm("ChecksumAlgorithm"),
  eTag("ETag"),
  encryptionStatus("EncryptionStatus"),
  intelligentTieringAccessTier("IntelligentTieringAccessTier"),
  isMultipartUploaded("IsMultipartUploaded"),
  lastModifiedDate("LastModifiedDate"),
  objectAccessControlList("ObjectAccessControlList"),
  objectLockLegalHoldStatus("ObjectLockLegalHoldStatus"),
  objectLockMode("ObjectLockMode"),
  objectLockRetainUntilDate("ObjectLockRetainUntilDate"),
  objectOwner("ObjectOwner"),
  replicationStatus("ReplicationStatus"),
  size("Size"),
  storageClass("StorageClass");

  static InventoryConfigurationOptionalFields fromValue(String value) =>
      switch (value) {
        "BucketKeyStatus" => .bucketKeyStatus,
        "ChecksumAlgorithm" => .checksumAlgorithm,
        "ETag" => .eTag,
        "EncryptionStatus" => .encryptionStatus,
        "IntelligentTieringAccessTier" => .intelligentTieringAccessTier,
        "IsMultipartUploaded" => .isMultipartUploaded,
        "LastModifiedDate" => .lastModifiedDate,
        "ObjectAccessControlList" => .objectAccessControlList,
        "ObjectLockLegalHoldStatus" => .objectLockLegalHoldStatus,
        "ObjectLockMode" => .objectLockMode,
        "ObjectLockRetainUntilDate" => .objectLockRetainUntilDate,
        "ObjectOwner" => .objectOwner,
        "ReplicationStatus" => .replicationStatus,
        "Size" => .size,
        "StorageClass" => .storageClass,
        _ => throw ArgumentError(
          'Unknown InventoryConfigurationOptionalFields value: $value',
        ),
      };
}
