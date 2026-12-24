// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_extension_response.dart';
import 'deployment_stacks_what_if_resource_change_response_deny_status_change.dart';
import 'deployment_stacks_what_if_resource_change_response_management_status_change.dart';
import 'deployment_stacks_what_if_resource_change_response_resource_configuration_changes.dart';

/// Information about a single resource change predicted by What-If operation.
class const DeploymentStacksWhatIfResourceChangeResponse({
  /// The API version the resource was deployed with
  required final pulumi.Input<String> apiVersion,

  /// The confidence level of the predicted change.
  required final pulumi.Input<String> changeCertainty,

  /// Type of change that will be made to the resource when the deployment is executed.
  required final pulumi.Input<String> changeType,

  /// The predicted changes to the deployment stack deny status of the resource.
  final pulumi.Input<
    DeploymentStacksWhatIfResourceChangeResponseDenyStatusChange?
  >?
  denyStatusChange,

  /// The resource id of the Deployment responsible for this change.
  final pulumi.Input<String?>? deploymentId,

  /// The extension the resource was deployed with.
  required final pulumi.Input<DeploymentExtensionResponse> extension,

  /// The ARM Resource ID of a resource managed by the deployment stack.
  required final pulumi.Input<String> id,

  /// The extensible resource identifiers.
  required final pulumi.Input<dynamic> identifiers,

  /// The predicted changes to the deployment stack management status of the resource.
  final pulumi.Input<
    DeploymentStacksWhatIfResourceChangeResponseManagementStatusChange?
  >?
  managementStatusChange,

  /// The predicted changes to the resource configuration.
  final pulumi.Input<
    DeploymentStacksWhatIfResourceChangeResponseResourceConfigurationChanges?
  >?
  resourceConfigurationChanges,

  /// The symbolic name of the resource being changed.
  final pulumi.Input<String?>? symbolicName,

  /// The resource type.
  required final pulumi.Input<String> type,

  /// The explanation about why the resource is unsupported by What-If.
  final pulumi.Input<String?>? unsupportedReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'changeCertainty': changeCertainty,
      'changeType': changeType,
      'denyStatusChange':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksWhatIfResourceChangeResponseDenyStatusChange,
            Map<String, dynamic>
          >(denyStatusChange, (value) => value.toMap()),
      'deploymentId': ?deploymentId,
      'extension':
          pulumi.Input.mapInputValue<
            DeploymentExtensionResponse,
            Map<String, dynamic>
          >(extension, (value) => value.toMap()),
      'id': id,
      'identifiers': identifiers,
      'managementStatusChange':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksWhatIfResourceChangeResponseManagementStatusChange,
            Map<String, dynamic>
          >(managementStatusChange, (value) => value.toMap()),
      'resourceConfigurationChanges':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksWhatIfResourceChangeResponseResourceConfigurationChanges,
            Map<String, dynamic>
          >(resourceConfigurationChanges, (value) => value.toMap()),
      'symbolicName': ?symbolicName,
      'type': type,
      'unsupportedReason': ?unsupportedReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      changeCertainty: pulumi.decodeInput(
        map['changeCertainty'],
        pulumi.decodeString,
      ),
      changeType: pulumi.decodeInput(map['changeType'], pulumi.decodeString),
      denyStatusChange: pulumi.decodeOptionalObjectInput(
        map['denyStatusChange'],
        DeploymentStacksWhatIfResourceChangeResponseDenyStatusChange.fromMap,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      extension: pulumi.decodeObjectInput(
        map['extension'],
        DeploymentExtensionResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identifiers: pulumi.decodeInput(map['identifiers'], (value) => value),
      managementStatusChange: pulumi.decodeOptionalObjectInput(
        map['managementStatusChange'],
        DeploymentStacksWhatIfResourceChangeResponseManagementStatusChange
            .fromMap,
      ),
      resourceConfigurationChanges: pulumi.decodeOptionalObjectInput(
        map['resourceConfigurationChanges'],
        DeploymentStacksWhatIfResourceChangeResponseResourceConfigurationChanges
            .fromMap,
      ),
      symbolicName: pulumi.decodeOptionalInput(
        map['symbolicName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unsupportedReason: pulumi.decodeOptionalInput(
        map['unsupportedReason'],
        pulumi.decodeString,
      ),
    );
  }
}
