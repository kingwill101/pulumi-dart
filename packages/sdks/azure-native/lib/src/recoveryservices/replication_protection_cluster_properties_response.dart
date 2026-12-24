// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_areplication_protection_cluster_details_response.dart';
import 'current_scenario_details_response.dart';
import 'health_error_response.dart';
import 'registered_cluster_nodes_response.dart';
import 'shared_disk_replication_item_properties_response.dart';

/// Replication protection cluster custom data details.
class const ReplicationProtectionClusterPropertiesResponse({
  /// The Current active location of the Protection cluster.
  final pulumi.Input<String?>? activeLocation,

  /// The Agent cluster Id.
  final pulumi.Input<String?>? agentClusterId,

  /// The allowed operations on the Replication protection cluster.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// A value indicating whether all nodes of the cluster are registered or not.
  final pulumi.Input<bool?>? areAllClusterNodesRegistered,

  /// The cluster FQDN.
  final pulumi.Input<String?>? clusterFqdn,

  /// The List of cluster Node FQDNs.
  final pulumi.Input<List<String>?>? clusterNodeFqdns,

  /// The List of Protected Item Id's.
  final pulumi.Input<List<String>?>? clusterProtectedItemIds,

  /// The registered node details.
  final pulumi.Input<List<RegisteredClusterNodesResponse>?>?
  clusterRegisteredNodes,

  /// The current scenario.
  final pulumi.Input<CurrentScenarioDetailsResponse?>? currentScenario,

  /// List of health errors.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The last successful failover time.
  final pulumi.Input<String?>? lastSuccessfulFailoverTime,

  /// The last successful test failover time.
  final pulumi.Input<String?>? lastSuccessfulTestFailoverTime,

  /// The name of Policy governing this PE.
  final pulumi.Input<String?>? policyFriendlyName,

  /// The Policy Id.
  final pulumi.Input<String?>? policyId,

  /// The friendly name of the primary fabric.
  final pulumi.Input<String?>? primaryFabricFriendlyName,

  /// The fabric provider of the primary fabric.
  final pulumi.Input<String?>? primaryFabricProvider,

  /// The name of primary protection container friendly name.
  final pulumi.Input<String?>? primaryProtectionContainerFriendlyName,

  /// The type of protection cluster type.
  final pulumi.Input<String?>? protectionClusterType,

  /// The protection status.
  final pulumi.Input<String?>? protectionState,

  /// The protection state description.
  final pulumi.Input<String?>? protectionStateDescription,

  /// The Replication cluster provider custom settings.
  final pulumi.Input<A2AReplicationProtectionClusterDetailsResponse?>?
  providerSpecificDetails,

  /// The provisioning state of the cluster.
  required final pulumi.Input<String> provisioningState,

  /// The recovery container Id.
  final pulumi.Input<String?>? recoveryContainerId,

  /// The friendly name of recovery fabric.
  final pulumi.Input<String?>? recoveryFabricFriendlyName,

  /// The Arm Id of recovery fabric.
  final pulumi.Input<String?>? recoveryFabricId,

  /// The name of recovery container friendly name.
  final pulumi.Input<String?>? recoveryProtectionContainerFriendlyName,

  /// The consolidated protection health for the VM taking any issues with SRS as well as all the replication units associated with the VM's replication group into account. This is a string representation of the ProtectionHealth enumeration.
  final pulumi.Input<String?>? replicationHealth,

  /// The shared disk properties.
  final pulumi.Input<SharedDiskReplicationItemPropertiesResponse?>?
  sharedDiskProperties,

  /// The Test failover state.
  final pulumi.Input<String?>? testFailoverState,

  /// The Test failover state description.
  final pulumi.Input<String?>? testFailoverStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocation': ?activeLocation,
      'agentClusterId': ?agentClusterId,
      'allowedOperations': ?allowedOperations,
      'areAllClusterNodesRegistered': ?areAllClusterNodesRegistered,
      'clusterFqdn': ?clusterFqdn,
      'clusterNodeFqdns': ?clusterNodeFqdns,
      'clusterProtectedItemIds': ?clusterProtectedItemIds,
      'clusterRegisteredNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegisteredClusterNodesResponse>,
            List<Map<String, dynamic>>
          >(
            clusterRegisteredNodes,
            (value) =>
                pulumi.Input.encodeList<
                  RegisteredClusterNodesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentScenario':
          ?pulumi.Input.mapOptionalInputValue<
            CurrentScenarioDetailsResponse,
            Map<String, dynamic>
          >(currentScenario, (value) => value.toMap()),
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
      'protectionClusterType': ?protectionClusterType,
      'protectionState': ?protectionState,
      'protectionStateDescription': ?protectionStateDescription,
      'providerSpecificDetails':
          ?pulumi.Input.mapOptionalInputValue<
            A2AReplicationProtectionClusterDetailsResponse,
            Map<String, dynamic>
          >(providerSpecificDetails, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'recoveryContainerId': ?recoveryContainerId,
      'recoveryFabricFriendlyName': ?recoveryFabricFriendlyName,
      'recoveryFabricId': ?recoveryFabricId,
      'recoveryProtectionContainerFriendlyName':
          ?recoveryProtectionContainerFriendlyName,
      'replicationHealth': ?replicationHealth,
      'sharedDiskProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SharedDiskReplicationItemPropertiesResponse,
            Map<String, dynamic>
          >(sharedDiskProperties, (value) => value.toMap()),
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
      agentClusterId: pulumi.decodeOptionalInput(
        map['agentClusterId'],
        pulumi.decodeString,
      ),
      allowedOperations: pulumi.decodeOptionalInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      areAllClusterNodesRegistered: pulumi.decodeOptionalInput(
        map['areAllClusterNodesRegistered'],
        pulumi.decodeBool,
      ),
      clusterFqdn: pulumi.decodeOptionalInput(
        map['clusterFqdn'],
        pulumi.decodeString,
      ),
      clusterNodeFqdns: pulumi.decodeOptionalInput(
        map['clusterNodeFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterProtectedItemIds: pulumi.decodeOptionalInput(
        map['clusterProtectedItemIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterRegisteredNodes: pulumi.decodeOptionalInput(
        map['clusterRegisteredNodes'],
        (value) => pulumi.decodeObjectList(
          value,
          RegisteredClusterNodesResponse.fromMap,
        ),
      ),
      currentScenario: pulumi.decodeOptionalObjectInput(
        map['currentScenario'],
        CurrentScenarioDetailsResponse.fromMap,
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
      protectionClusterType: pulumi.decodeOptionalInput(
        map['protectionClusterType'],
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
      providerSpecificDetails: pulumi.decodeOptionalObjectInput(
        map['providerSpecificDetails'],
        A2AReplicationProtectionClusterDetailsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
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
      replicationHealth: pulumi.decodeOptionalInput(
        map['replicationHealth'],
        pulumi.decodeString,
      ),
      sharedDiskProperties: pulumi.decodeOptionalObjectInput(
        map['sharedDiskProperties'],
        SharedDiskReplicationItemPropertiesResponse.fromMap,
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
