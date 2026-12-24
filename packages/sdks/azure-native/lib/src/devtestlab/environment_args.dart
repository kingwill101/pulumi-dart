// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_deployment_properties.dart';

/// {@template pulumi_devtestlab_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_environment_args_doc}
class const EnvironmentArgs({
  /// The display name of the Azure Resource Manager template that produced the environment.
  final pulumi.Input<String?>? armTemplateDisplayName,

  /// The deployment properties of the environment.
  final pulumi.Input<EnvironmentDeploymentProperties?>? deploymentProperties,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the environment.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the user profile.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armTemplateDisplayName': ?armTemplateDisplayName,
      'deploymentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentDeploymentProperties,
            Map<String, dynamic>
          >(deploymentProperties, (value) => value.toMap()),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armTemplateDisplayName: pulumi.decodeOptionalInput(
        map['armTemplateDisplayName'],
        pulumi.decodeString,
      ),
      deploymentProperties: pulumi.decodeOptionalObjectInput(
        map['deploymentProperties'],
        EnvironmentDeploymentProperties.fromMap,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
