// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_properties.dart';

/// {@template pulumi_resources_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_resources_deployment_args_doc}
class const DeploymentArgs({
  /// The name of the deployment.
  final pulumi.Input<String?>? deploymentName,

  /// The location to store the deployment data.
  final pulumi.Input<String?>? location,

  /// The deployment properties.
  required final pulumi.Input<DeploymentProperties> properties,

  /// The name of the resource group to deploy the resources to. The name is case insensitive. The resource group must already exist.
  required final pulumi.Input<String> resourceGroupName,

  /// Deployment tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            DeploymentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        DeploymentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
