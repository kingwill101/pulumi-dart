// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings.dart';

/// Deployment resource properties payload
class const DeploymentResourceProperties({
  /// Indicates whether the Deployment is active
  final pulumi.Input<bool?>? active,

  /// Deployment settings of the Deployment
  final pulumi.Input<DeploymentSettings?>? deploymentSettings,

  /// Uploaded source information of the deployment.
  final pulumi.Input<dynamic>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'deploymentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettings,
            Map<String, dynamic>
          >(deploymentSettings, (value) => value.toMap()),
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      deploymentSettings: pulumi.decodeOptionalObjectInput(
        map['deploymentSettings'],
        DeploymentSettings.fromMap,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
    );
  }
}
