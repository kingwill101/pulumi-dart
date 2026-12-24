// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_connection_deployment_args_doc}
/// The set of arguments for ConnectionDeployment.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_connection_deployment_args_doc}
class const ConnectionDeploymentArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// Name of the deployment resource
  final pulumi.Input<String?>? deploymentName,
  required final pulumi.Input<dynamic> properties,

  /// Api version used by proxy call
  final pulumi.Input<String?>? proxyApiVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'deploymentName': ?deploymentName,
      'properties': properties,
      'proxyApiVersion': ?proxyApiVersion,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      proxyApiVersion: pulumi.decodeOptionalInput(
        map['proxyApiVersion'],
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
