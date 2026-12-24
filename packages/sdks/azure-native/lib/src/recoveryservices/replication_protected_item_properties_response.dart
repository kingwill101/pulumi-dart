// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'current_scenario_details_response.dart';
import 'health_error_response.dart';

/// Replication protected item custom data details.
class const ReplicationProtectedItemPropertiesResponse({
  /// The Current active location of the PE.
  final pulumi.Input<String?>? activeLocation,

  /// The allowed operations on the Replication protected item.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// The current scenario.
  final pulumi.Input<CurrentScenarioDetailsResponse?>? currentScenario,

  /// The correlation Id for events associated with this protected item.
  final pulumi.Input<String?>? eventCorrelationId,

  /// The consolidated failover health for the VM.
  final pulumi.Input<String?>? failoverHealth,

  /// The recovery point ARM Id to which the Vm was failed over.
  final pulumi.Input<String?>? failoverRecoveryPointId,

  /// The name.
  final pulumi.Input<String?>? friendlyName,

  /// List of health errors.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The Last successful failover time.
  final pulumi.Input<String?>? lastSuccessfulFailoverTime,

  /// The Last successful test failover time.
  final pulumi.Input<String?>? lastSuccessfulTestFailoverTime,

  /// The name of Policy governing this PE.
  final pulumi.Input<String?>? policyFriendlyName,

  /// The ID of Policy governing this PE.
  final pulumi.Input<String?>? policyId,

  /// The friendly name of the primary fabric.
  final pulumi.Input<String?>? primaryFabricFriendlyName,

  /// The fabric provider of the primary fabric.
  final pulumi.Input<String?>? primaryFabricProvider,

  /// The name of primary protection container friendly name.
  final pulumi.Input<String?>? primaryProtectionContainerFriendlyName,

  /// The protected item ARM Id.
  final pulumi.Input<String?>? protectableItemId,

  /// The type of protected item type.
  final pulumi.Input<String?>? protectedItemType,

  /// The protection status.
  final pulumi.Input<String?>? protectionState,

  /// The protection state description.
  final pulumi.Input<String?>? protectionStateDescription,

  /// The Replication provider custom settings.
  final pulumi.Input<dynamic>? providerSpecificDetails,

  /// The recovery container Id.
  final pulumi.Input<String?>? recoveryContainerId,

  /// The friendly name of recovery fabric.
  final pulumi.Input<String?>? recoveryFabricFriendlyName,

  /// The Arm Id of recovery fabric.
  final pulumi.Input<String?>? recoveryFabricId,

  /// The name of recovery container friendly name.
  final pulumi.Input<String?>? recoveryProtectionContainerFriendlyName,

  /// The recovery provider ARM Id.
  final pulumi.Input<String?>? recoveryServicesProviderId,

  /// The consolidated protection health for the VM taking any issues with SRS as well as all the replication units associated with the VM's replication group into account. This is a string representation of the ProtectionHealth enumeration.
  final pulumi.Input<String?>? replicationHealth,

  /// The switch provider state.
  final pulumi.Input<String?>? switchProviderState,

  /// The switch provider state description.
  final pulumi.Input<String?>? switchProviderStateDescription,

  /// The Test failover state.
  final pulumi.Input<String?>? testFailoverState,

  /// The Test failover state description.
  final pulumi.Input<String?>? testFailoverStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocation': ?activeLocation,
      'allowedOperations': ?allowedOperations,
      'currentScenario':
          ?pulumi.Input.mapOptionalInputValue<
            CurrentScenarioDetailsResponse,
            Map<String, dynamic>
          >(currentScenario, (value) => value.toMap()),
      'eventCorrelationId': ?eventCorrelationId,
      'failoverHealth': ?failoverHealth,
      'failoverRecoveryPointId': ?failoverRecoveryPointId,
      'friendlyName': ?friendlyName,
      'healthErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastSuccessfulFailoverTime': ?lastSuccessfulFailoverTime,
      'lastSuccessfulTestFailoverTime': ?lastSuccessfulTestFailoverTime,
      'policyFriendlyName': ?policyFriendlyName,
      'policyId': ?policyId,
      'primaryFabricFriendlyName': ?primaryFabricFriendlyName,
      'primaryFabricProvider': ?primaryFabricProvider,
      'primaryProtectionContainerFriendlyName':
          ?primaryProtectionContainerFriendlyName,
      'protectableItemId': ?protectableItemId,
      'protectedItemType': ?protectedItemType,
      'protectionState': ?protectionState,
      'protectionStateDescription': ?protectionStateDescription,
      'providerSpecificDetails': ?providerSpecificDetails,
      'recoveryContainerId': ?recoveryContainerId,
      'recoveryFabricFriendlyName': ?recoveryFabricFriendlyName,
      'recoveryFabricId': ?recoveryFabricId,
      'recoveryProtectionContainerFriendlyName':
          ?recoveryProtectionContainerFriendlyName,
      'recoveryServicesProviderId': ?recoveryServicesProviderId,
      'replicationHealth': ?replicationHealth,
      'switchProviderState': ?switchProviderState,
      'switchProviderStateDescription': ?switchProviderStateDescription,
      'testFailoverState': ?testFailoverState,
      'testFailoverStateDescription': ?testFailoverStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeLocation: pulumi.decodeOptionalInput(
        map['activeLocation'],
        pulumi.decodeString,
      ),
      allowedOperations: pulumi.decodeOptionalInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      currentScenario: pulumi.decodeOptionalObjectInput(
        map['currentScenario'],
        CurrentScenarioDetailsResponse.fromMap,
      ),
      eventCorrelationId: pulumi.decodeOptionalInput(
        map['eventCorrelationId'],
        pulumi.decodeString,
      ),
      failoverHealth: pulumi.decodeOptionalInput(
        map['failoverHealth'],
        pulumi.decodeString,
      ),
      failoverRecoveryPointId: pulumi.decodeOptionalInput(
        map['failoverRecoveryPointId'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      lastSuccessfulFailoverTime: pulumi.decodeOptionalInput(
        map['lastSuccessfulFailoverTime'],
        pulumi.decodeString,
      ),
      lastSuccessfulTestFailoverTime: pulumi.decodeOptionalInput(
        map['lastSuccessfulTestFailoverTime'],
        pulumi.decodeString,
      ),
      policyFriendlyName: pulumi.decodeOptionalInput(
        map['policyFriendlyName'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      primaryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['primaryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      primaryFabricProvider: pulumi.decodeOptionalInput(
        map['primaryFabricProvider'],
        pulumi.decodeString,
      ),
      primaryProtectionContainerFriendlyName: pulumi.decodeOptionalInput(
        map['primaryProtectionContainerFriendlyName'],
        pulumi.decodeString,
      ),
      protectableItemId: pulumi.decodeOptionalInput(
        map['protectableItemId'],
        pulumi.decodeString,
      ),
      protectedItemType: pulumi.decodeOptionalInput(
        map['protectedItemType'],
        pulumi.decodeString,
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      protectionStateDescription: pulumi.decodeOptionalInput(
        map['protectionStateDescription'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
      recoveryContainerId: pulumi.decodeOptionalInput(
        map['recoveryContainerId'],
        pulumi.decodeString,
      ),
      recoveryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['recoveryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      recoveryFabricId: pulumi.decodeOptionalInput(
        map['recoveryFabricId'],
        pulumi.decodeString,
      ),
      recoveryProtectionContainerFriendlyName: pulumi.decodeOptionalInput(
        map['recoveryProtectionContainerFriendlyName'],
        pulumi.decodeString,
      ),
      recoveryServicesProviderId: pulumi.decodeOptionalInput(
        map['recoveryServicesProviderId'],
        pulumi.decodeString,
      ),
      replicationHealth: pulumi.decodeOptionalInput(
        map['replicationHealth'],
        pulumi.decodeString,
      ),
      switchProviderState: pulumi.decodeOptionalInput(
        map['switchProviderState'],
        pulumi.decodeString,
      ),
      switchProviderStateDescription: pulumi.decodeOptionalInput(
        map['switchProviderStateDescription'],
        pulumi.decodeString,
      ),
      testFailoverState: pulumi.decodeOptionalInput(
        map['testFailoverState'],
        pulumi.decodeString,
      ),
      testFailoverStateDescription: pulumi.decodeOptionalInput(
        map['testFailoverStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
