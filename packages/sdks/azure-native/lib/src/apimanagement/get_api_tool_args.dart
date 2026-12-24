// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_api_tool_args_doc}
/// Arguments for getApiTool.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_api_tool_args_doc}
class const GetApiToolArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  required final pulumi.Input<String> apiId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tool identifier within an API. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> toolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'toolId': toolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      toolId: pulumi.decodeInput(map['toolId'], pulumi.decodeString),
    );
  }
}
