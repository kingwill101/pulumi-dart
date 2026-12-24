// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_instance_response.dart';
import 'deployment_settings_response.dart';

/// Deployment resource properties payload
class const DeploymentResourcePropertiesResponse({
  /// Indicates whether the Deployment is active
  final pulumi.Input<bool?>? active,

  /// Deployment settings of the Deployment
  final pulumi.Input<DeploymentSettingsResponse?>? deploymentSettings,

  /// Collection of instances belong to the Deployment
  required final pulumi.Input<List<DeploymentInstanceResponse>> instances,

  /// Provisioning state of the Deployment
  required final pulumi.Input<String> provisioningState,

  /// Uploaded source information of the deployment.
  final pulumi.Input<dynamic>? source,

  /// Status of the Deployment
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'deploymentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsResponse,
            Map<String, dynamic>
          >(deploymentSettings, (value) => value.toMap()),
      'instances':
          pulumi.Input.mapInputValue<
            List<DeploymentInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'source': ?source,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      deploymentSettings: pulumi.decodeOptionalObjectInput(
        map['deploymentSettings'],
        DeploymentSettingsResponse.fromMap,
      ),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentInstanceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
