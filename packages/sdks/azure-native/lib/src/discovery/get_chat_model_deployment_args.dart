// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discovery_get_chat_model_deployment_args_doc}
/// Arguments for getChatModelDeployment.
/// {@endtemplate}
/// {@macro pulumi_discovery_get_chat_model_deployment_args_doc}
class const GetChatModelDeploymentArgs({
  /// The name of the ChatModelDeployment
  required final pulumi.Input<String> chatModelDeploymentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Workspace
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatModelDeploymentName': chatModelDeploymentName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatModelDeploymentName: pulumi.decodeInput(
        map['chatModelDeploymentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
