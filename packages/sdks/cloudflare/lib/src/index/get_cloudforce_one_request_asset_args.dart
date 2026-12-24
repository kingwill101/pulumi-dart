// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_cloudforce_one_request_asset_get_cloudforce_one_request_asset_args_doc}
/// Arguments for getCloudforceOneRequestAsset.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloudforce_one_request_asset_get_cloudforce_one_request_asset_args_doc}
class const GetCloudforceOneRequestAssetArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// UUID.
  required final pulumi.Input<String> assetId,

  /// UUID.
  required final pulumi.Input<String> requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'assetId': assetId,
      'requestId': requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      assetId: pulumi.decodeInput(map['assetId'], pulumi.decodeString),
      requestId: pulumi.decodeInput(map['requestId'], pulumi.decodeString),
    );
  }
}
