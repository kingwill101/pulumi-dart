// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apicenter_get_api_definition_args_doc}
/// Arguments for getApiDefinition.
/// {@endtemplate}
/// {@macro pulumi_apicenter_get_api_definition_args_doc}
class const GetApiDefinitionArgs({
  /// The name of the API.
  required final pulumi.Input<String> apiName,

  /// The name of the API definition.
  required final pulumi.Input<String> definitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// The name of the API version.
  required final pulumi.Input<String> versionName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': apiName,
      'definitionName': definitionName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'versionName': versionName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      definitionName: pulumi.decodeInput(
        map['definitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
