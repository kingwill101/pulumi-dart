// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_tag_operation_link_args_doc}
/// The set of arguments for TagOperationLink.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_tag_operation_link_args_doc}
class const TagOperationLinkArgs({
  /// Full resource Id of an API operation.
  required final pulumi.Input<String> operationId,

  /// Tag-operation link identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? operationLinkId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tag identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> tagId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationId': operationId,
      'operationLinkId': ?operationLinkId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tagId': tagId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      operationLinkId: pulumi.decodeOptionalInput(
        map['operationLinkId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tagId: pulumi.decodeInput(map['tagId'], pulumi.decodeString),
    );
  }
}
