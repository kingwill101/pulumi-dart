// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_status_response.dart';
import 'reconciliation_policy_properties_response.dart';

/// Instance Properties
class const InstancePropertiesResponse({
  /// State of instance
  final pulumi.Input<String?>? activeState,

  /// Deployment timestamp of instance
  required final pulumi.Input<double> deploymentTimestampEpoch,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Reconciliation policy of instance
  final pulumi.Input<ReconciliationPolicyPropertiesResponse?>?
  reconciliationPolicy,

  /// Scope of instance
  final pulumi.Input<String?>? solutionScope,

  /// Solution version of instance
  required final pulumi.Input<String> solutionVersionId,

  /// Status of instance
  required final pulumi.Input<DeploymentStatusResponse> status,

  /// Target of instance
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeState': ?activeState,
      'deploymentTimestampEpoch': deploymentTimestampEpoch,
      'provisioningState': provisioningState,
      'reconciliationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ReconciliationPolicyPropertiesResponse,
            Map<String, dynamic>
          >(reconciliationPolicy, (value) => value.toMap()),
      'solutionScope': ?solutionScope,
      'solutionVersionId': solutionVersionId,
      'status':
          pulumi.Input.mapInputValue<
            DeploymentStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeState: pulumi.decodeOptionalInput(
        map['activeState'],
        pulumi.decodeString,
      ),
      deploymentTimestampEpoch: pulumi.decodeInput(
        map['deploymentTimestampEpoch'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reconciliationPolicy: pulumi.decodeOptionalObjectInput(
        map['reconciliationPolicy'],
        ReconciliationPolicyPropertiesResponse.fromMap,
      ),
      solutionScope: pulumi.decodeOptionalInput(
        map['solutionScope'],
        pulumi.decodeString,
      ),
      solutionVersionId: pulumi.decodeInput(
        map['solutionVersionId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        DeploymentStatusResponse.fromMap,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
