// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_tag_by_operation_args_doc}
/// Arguments for getTagByOperation.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_tag_by_operation_args_doc}
class const GetTagByOperationArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  required final pulumi.Input<String> apiId,

  /// Operation identifier within an API. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> operationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tag identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> tagId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'operationId': operationId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tagId': tagId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tagId: pulumi.decodeInput(map['tagId'], pulumi.decodeString),
    );
  }
}
