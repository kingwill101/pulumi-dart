// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_content_item_args_doc}
/// The set of arguments for ContentItem.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_content_item_args_doc}
class const ContentItemArgs({
  /// Content item identifier.
  final pulumi.Input<String?>? contentItemId,

  /// Content type identifier.
  required final pulumi.Input<String> contentTypeId,

  /// Properties of the content item.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentItemId': ?contentItemId,
      'contentTypeId': contentTypeId,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentItemId: pulumi.decodeOptionalInput(
        map['contentItemId'],
        pulumi.decodeString,
      ),
      contentTypeId: pulumi.decodeInput(
        map['contentTypeId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
