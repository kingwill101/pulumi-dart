// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_server.dart';

/// {@template pulumi_apicenter_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_apicenter_deployment_args_doc}
class const DeploymentArgs({
  /// The name of the API.
  required final pulumi.Input<String> apiName,

  /// The custom metadata defined for API catalog entities.
  final pulumi.Input<dynamic>? customProperties,

  /// API center-scoped definition resource ID.
  final pulumi.Input<String?>? definitionId,

  /// The name of the API deployment.
  final pulumi.Input<String?>? deploymentName,

  /// Description of the deployment.
  final pulumi.Input<String?>? description,

  /// API center-scoped environment resource ID.
  final pulumi.Input<String?>? environmentId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The deployment server
  final pulumi.Input<DeploymentServer?>? server,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// State of API deployment.
  final pulumi.Input<dynamic>? state,

  /// API deployment title
  final pulumi.Input<String?>? title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': apiName,
      'customProperties': ?customProperties,
      'definitionId': ?definitionId,
      'deploymentName': ?deploymentName,
      'description': ?description,
      'environmentId': ?environmentId,
      'resourceGroupName': resourceGroupName,
      'server':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentServer,
            Map<String, dynamic>
          >(server, (value) => value.toMap()),
      'serviceName': serviceName,
      'state': ?state,
      'title': ?title,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      definitionId: pulumi.decodeOptionalInput(
        map['definitionId'],
        pulumi.decodeString,
      ),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalObjectInput(
        map['server'],
        DeploymentServer.fromMap,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
