// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cloudforce_one_request_asset_cloudforce_one_request_asset_args_doc}
/// The set of arguments for CloudforceOneRequestAsset.
/// {@endtemplate}
/// {@macro pulumi_index_cloudforce_one_request_asset_cloudforce_one_request_asset_args_doc}
class const CloudforceOneRequestAssetArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Page number of results.
  required final pulumi.Input<int> page,

  /// Number of results per page.
  required final pulumi.Input<int> perPage,

  /// UUID.
  required final pulumi.Input<String> requestId,

  /// Asset file to upload.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'page': page,
      'perPage': perPage,
      'requestId': requestId,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      page: pulumi.decodeInput(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeInput(map['perPage'], pulumi.decodeInt),
      requestId: pulumi.decodeInput(map['requestId'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
