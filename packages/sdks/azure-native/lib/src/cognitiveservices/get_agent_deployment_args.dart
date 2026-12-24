// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_agent_deployment_args_doc}
/// Arguments for getAgentDeployment.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_agent_deployment_args_doc}
class const GetAgentDeploymentArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the application associated with the Cognitive Services Account
  required final pulumi.Input<String> appName,

  /// The name of the deployment associated with the Cognitive Services Account
  required final pulumi.Input<String> deploymentName,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'appName': appName,
      'deploymentName': deploymentName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
