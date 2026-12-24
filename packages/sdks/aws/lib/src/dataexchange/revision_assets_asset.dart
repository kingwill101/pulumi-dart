// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset_create_s3_data_access_from_s3_bucket.dart';
import 'revision_assets_asset_import_assets_from_s3.dart';
import 'revision_assets_asset_import_assets_from_signed_url.dart';

class const RevisionAssetsAsset({
  /// The ARN of the Data Exchange Revision Assets.
  final pulumi.Input<String?>? arn,

  /// A block to create S3 data access from an S3 bucket. See Create S3 Data Access from S3 Bucket for more details.
  final pulumi.Input<RevisionAssetsAssetCreateS3DataAccessFromS3Bucket?>?
  createS3DataAccessFromS3Bucket,

  /// The timestamp when the revision was created, in RFC3339 format.
  final pulumi.Input<String?>? createdAt,

  /// The unique identifier for the revision.
  final pulumi.Input<String?>? id,

  /// A block to import assets from S3. See Import Assets from S3 for more details.
  final pulumi.Input<RevisionAssetsAssetImportAssetsFromS3?>?
  importAssetsFromS3,

  /// A block to import assets from a signed URL. See Import Assets from Signed URL for more details.
  final pulumi.Input<RevisionAssetsAssetImportAssetsFromSignedUrl?>?
  importAssetsFromSignedUrl,
  final pulumi.Input<String?>? name,

  /// The timestamp when the revision was last updated, in RFC3339 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createS3DataAccessFromS3Bucket':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsAssetCreateS3DataAccessFromS3Bucket,
            Map<String, dynamic>
          >(createS3DataAccessFromS3Bucket, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'id': ?id,
      'importAssetsFromS3':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsAssetImportAssetsFromS3,
            Map<String, dynamic>
          >(importAssetsFromS3, (value) => value.toMap()),
      'importAssetsFromSignedUrl':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsAssetImportAssetsFromSignedUrl,
            Map<String, dynamic>
          >(importAssetsFromSignedUrl, (value) => value.toMap()),
      'name': ?name,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createS3DataAccessFromS3Bucket: pulumi.decodeOptionalObjectInput(
        map['createS3DataAccessFromS3Bucket'],
        RevisionAssetsAssetCreateS3DataAccessFromS3Bucket.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      importAssetsFromS3: pulumi.decodeOptionalObjectInput(
        map['importAssetsFromS3'],
        RevisionAssetsAssetImportAssetsFromS3.fromMap,
      ),
      importAssetsFromSignedUrl: pulumi.decodeOptionalObjectInput(
        map['importAssetsFromSignedUrl'],
        RevisionAssetsAssetImportAssetsFromSignedUrl.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
