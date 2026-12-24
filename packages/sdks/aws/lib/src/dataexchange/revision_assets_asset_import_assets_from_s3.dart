// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset_import_assets_from_s3_asset_source.dart';

class const RevisionAssetsAssetImportAssetsFromS3({
  /// A block specifying the source bucket and key for the asset. This block supports the following:
  final pulumi.Input<RevisionAssetsAssetImportAssetsFromS3AssetSource?>?
  assetSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetSource':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsAssetImportAssetsFromS3AssetSource,
            Map<String, dynamic>
          >(assetSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetSource: pulumi.decodeOptionalObjectInput(
        map['assetSource'],
        RevisionAssetsAssetImportAssetsFromS3AssetSource.fromMap,
      ),
    );
  }
}
