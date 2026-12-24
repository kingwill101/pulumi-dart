// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset_create_s3_data_access_from_s3_bucket_asset_source_kms_keys_to_grant.dart';

class const RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSource({
  /// The name of the S3 bucket.
  required final pulumi.Input<String> bucket,

  /// List of key prefixes in the S3 bucket.
  final pulumi.Input<List<String>?>? keyPrefixes,

  /// List of object keys in the S3 bucket.
  final pulumi.Input<List<String>?>? keys,
  final pulumi.Input<
    List<
      RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSourceKmsKeysToGrant
    >?
  >?
  kmsKeysToGrants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'keyPrefixes': ?keyPrefixes,
      'keys': ?keys,
      'kmsKeysToGrants':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSourceKmsKeysToGrant
            >,
            List<Map<String, dynamic>>
          >(
            kmsKeysToGrants,
            (value) =>
                pulumi.Input.encodeList<
                  RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSourceKmsKeysToGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      keyPrefixes: pulumi.decodeOptionalInput(
        map['keyPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeysToGrants: pulumi.decodeOptionalInput(
        map['kmsKeysToGrants'],
        (value) => pulumi.decodeObjectList(
          value,
          RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSourceKmsKeysToGrant
              .fromMap,
        ),
      ),
    );
  }
}
