// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_content_item_args_doc}
/// Arguments for getContentItem.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_content_item_args_doc}
class const GetContentItemArgs({
  /// Content item identifier.
  required final pulumi.Input<String> contentItemId,

  /// Content type identifier.
  required final pulumi.Input<String> contentTypeId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentItemId': contentItemId,
      'contentTypeId': contentTypeId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentItemId: pulumi.decodeInput(
        map['contentItemId'],
        pulumi.decodeString,
      ),
      contentTypeId: pulumi.decodeInput(
        map['contentTypeId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
