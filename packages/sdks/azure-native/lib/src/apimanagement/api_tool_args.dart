// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_tool_args_doc}
/// The set of arguments for ApiTool.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_tool_args_doc}
class const ApiToolArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  required final pulumi.Input<String> apiId,

  /// Description of the tool.
  final pulumi.Input<String?>? description,

  /// Tool Name. MCP tool name must contain only letters, numbers, underscores, and hyphens.
  final pulumi.Input<String?>? displayName,

  /// Identifier of the operation this MCP tool is associated with in the form of /apis/{apiId}/operations/{operationId}.
  final pulumi.Input<String?>? operationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tool identifier within an API. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? toolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'description': ?description,
      'displayName': ?displayName,
      'operationId': ?operationId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'toolId': ?toolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      toolId: pulumi.decodeOptionalInput(map['toolId'], pulumi.decodeString),
    );
  }
}
