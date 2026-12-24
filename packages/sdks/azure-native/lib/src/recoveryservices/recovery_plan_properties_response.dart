// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'current_scenario_details_response.dart';
import 'recovery_plan_a2_adetails_response.dart';
import 'recovery_plan_group_response.dart';

/// Recovery plan properties.
class const RecoveryPlanPropertiesResponse({
  /// The list of allowed operations.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// The current scenario details.
  final pulumi.Input<CurrentScenarioDetailsResponse?>? currentScenario,

  /// The recovery plan status.
  final pulumi.Input<String?>? currentScenarioStatus,

  /// The recovery plan status description.
  final pulumi.Input<String?>? currentScenarioStatusDescription,

  /// The failover deployment model.
  final pulumi.Input<String?>? failoverDeploymentModel,

  /// The friendly name.
  final pulumi.Input<String?>? friendlyName,

  /// The recovery plan groups.
  final pulumi.Input<List<RecoveryPlanGroupResponse>?>? groups,

  /// The start time of the last planned failover.
  final pulumi.Input<String?>? lastPlannedFailoverTime,

  /// The start time of the last test failover.
  final pulumi.Input<String?>? lastTestFailoverTime,

  /// The start time of the last unplanned failover.
  final pulumi.Input<String?>? lastUnplannedFailoverTime,

  /// The primary fabric friendly name.
  final pulumi.Input<String?>? primaryFabricFriendlyName,

  /// The primary fabric Id.
  final pulumi.Input<String?>? primaryFabricId,

  /// The provider id and provider specific details.
  final pulumi.Input<List<RecoveryPlanA2ADetailsResponse>?>?
  providerSpecificDetails,

  /// The recovery fabric friendly name.
  final pulumi.Input<String?>? recoveryFabricFriendlyName,

  /// The recovery fabric Id.
  final pulumi.Input<String?>? recoveryFabricId,

  /// The list of replication providers.
  final pulumi.Input<List<String>?>? replicationProviders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': ?allowedOperations,
      'currentScenario':
          ?pulumi.Input.mapOptionalInputValue<
            CurrentScenarioDetailsResponse,
            Map<String, dynamic>
          >(currentScenario, (value) => value.toMap()),
      'currentScenarioStatus': ?currentScenarioStatus,
      'currentScenarioStatusDescription': ?currentScenarioStatusDescription,
      'failoverDeploymentModel': ?failoverDeploymentModel,
      'friendlyName': ?friendlyName,
      'groups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanGroupResponse>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastPlannedFailoverTime': ?lastPlannedFailoverTime,
      'lastTestFailoverTime': ?lastTestFailoverTime,
      'lastUnplannedFailoverTime': ?lastUnplannedFailoverTime,
      'primaryFabricFriendlyName': ?primaryFabricFriendlyName,
      'primaryFabricId': ?primaryFabricId,
      'providerSpecificDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanA2ADetailsResponse>,
            List<Map<String, dynamic>>
          >(
            providerSpecificDetails,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanA2ADetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryFabricFriendlyName': ?recoveryFabricFriendlyName,
      'recoveryFabricId': ?recoveryFabricId,
      'replicationProviders': ?replicationProviders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeOptionalInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      currentScenario: pulumi.decodeOptionalObjectInput(
        map['currentScenario'],
        CurrentScenarioDetailsResponse.fromMap,
      ),
      currentScenarioStatus: pulumi.decodeOptionalInput(
        map['currentScenarioStatus'],
        pulumi.decodeString,
      ),
      currentScenarioStatusDescription: pulumi.decodeOptionalInput(
        map['currentScenarioStatusDescription'],
        pulumi.decodeString,
      ),
      failoverDeploymentModel: pulumi.decodeOptionalInput(
        map['failoverDeploymentModel'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) =>
            pulumi.decodeObjectList(value, RecoveryPlanGroupResponse.fromMap),
      ),
      lastPlannedFailoverTime: pulumi.decodeOptionalInput(
        map['lastPlannedFailoverTime'],
        pulumi.decodeString,
      ),
      lastTestFailoverTime: pulumi.decodeOptionalInput(
        map['lastTestFailoverTime'],
        pulumi.decodeString,
      ),
      lastUnplannedFailoverTime: pulumi.decodeOptionalInput(
        map['lastUnplannedFailoverTime'],
        pulumi.decodeString,
      ),
      primaryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['primaryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      primaryFabricId: pulumi.decodeOptionalInput(
        map['primaryFabricId'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          RecoveryPlanA2ADetailsResponse.fromMap,
        ),
      ),
      recoveryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['recoveryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      recoveryFabricId: pulumi.decodeOptionalInput(
        map['recoveryFabricId'],
        pulumi.decodeString,
      ),
      replicationProviders: pulumi.decodeOptionalInput(
        map['replicationProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
