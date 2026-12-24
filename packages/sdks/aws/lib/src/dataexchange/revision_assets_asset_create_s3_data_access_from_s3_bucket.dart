// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset_create_s3_data_access_from_s3_bucket_asset_source.dart';

class const RevisionAssetsAssetCreateS3DataAccessFromS3Bucket({
  final pulumi.Input<String?>? accessPointAlias,
  final pulumi.Input<String?>? accessPointArn,

  /// A block specifying the source bucket for the asset. This block supports the following:
  final pulumi.Input<
    RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSource?
  >?
  assetSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointAlias': ?accessPointAlias,
      'accessPointArn': ?accessPointArn,
      'assetSource':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSource,
            Map<String, dynamic>
          >(assetSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointAlias: pulumi.decodeOptionalInput(
        map['accessPointAlias'],
        pulumi.decodeString,
      ),
      accessPointArn: pulumi.decodeOptionalInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      assetSource: pulumi.decodeOptionalObjectInput(
        map['assetSource'],
        RevisionAssetsAssetCreateS3DataAccessFromS3BucketAssetSource.fromMap,
      ),
    );
  }
}
