// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_properties.dart';

/// {@template pulumi_resources_deployment_at_management_group_scope_args_doc}
/// The set of arguments for DeploymentAtManagementGroupScope.
/// {@endtemplate}
/// {@macro pulumi_resources_deployment_at_management_group_scope_args_doc}
class const DeploymentAtManagementGroupScopeArgs({
  /// The name of the deployment.
  final pulumi.Input<String?>? deploymentName,

  /// The management group ID.
  required final pulumi.Input<String> groupId,

  /// The location to store the deployment data.
  final pulumi.Input<String?>? location,

  /// The deployment properties.
  required final pulumi.Input<DeploymentProperties> properties,

  /// Deployment tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'groupId': groupId,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            DeploymentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        DeploymentProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
