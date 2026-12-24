// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_rcm_failback_discovered_protected_vm_details_response.dart';
import 'in_mage_rcm_failback_mobility_agent_details_response.dart';
import 'in_mage_rcm_failback_nic_details_response.dart';
import 'in_mage_rcm_failback_protected_disk_details_response.dart';

/// InMageRcmFailback provider specific details.
class const InMageRcmFailbackReplicationDetailsResponse({
  /// The ARM Id of the azure VM.
  required final pulumi.Input<String> azureVirtualMachineId,

  /// The discovered VM information.
  final pulumi.Input<InMageRcmFailbackDiscoveredProtectedVmDetailsResponse?>?
  discoveredVmDetails,

  /// The initial replication processed bytes. This includes sum of total bytes transferred and matched bytes on all selected disks in source VM.
  required final pulumi.Input<double> initialReplicationProcessedBytes,

  /// The initial replication progress health.
  required final pulumi.Input<String> initialReplicationProgressHealth,

  /// The initial replication progress percentage.
  required final pulumi.Input<int> initialReplicationProgressPercentage,

  /// The initial replication transferred bytes from source VM to target for all selected disks on source VM.
  required final pulumi.Input<double> initialReplicationTransferredBytes,

  /// Gets the Instance type.
  /// Expected value is 'InMageRcmFailback'.
  required final pulumi.Input<String> instanceType,

  /// The virtual machine internal identifier.
  required final pulumi.Input<String> internalIdentifier,

  /// A value indicating whether agent registration was successful after failover.
  required final pulumi.Input<bool> isAgentRegistrationSuccessfulAfterFailover,

  /// The last planned failover start time.
  required final pulumi.Input<String> lastPlannedFailoverStartTime,

  /// The last planned failover status.
  required final pulumi.Input<String> lastPlannedFailoverStatus,

  /// The policy friendly name used by the forward replication.
  required final pulumi.Input<String> lastUsedPolicyFriendlyName,

  /// The policy Id used by the forward replication.
  required final pulumi.Input<String> lastUsedPolicyId,

  /// The log storage account ARM Id.
  required final pulumi.Input<String> logStorageAccountId,

  /// The mobility agent information.
  final pulumi.Input<InMageRcmFailbackMobilityAgentDetailsResponse?>?
  mobilityAgentDetails,

  /// The multi VM group name.
  required final pulumi.Input<String> multiVmGroupName,

  /// The type of the OS on the VM.
  required final pulumi.Input<String> osType,

  /// The list of protected disks.
  final pulumi.Input<List<InMageRcmFailbackProtectedDiskDetailsResponse>?>?
  protectedDisks,

  /// The reprotect agent Id.
  required final pulumi.Input<String> reprotectAgentId,

  /// The reprotect agent name.
  required final pulumi.Input<String> reprotectAgentName,

  /// The resync processed bytes. This includes sum of total bytes transferred and matched bytes on all selected disks in source VM.
  required final pulumi.Input<double> resyncProcessedBytes,

  /// The resync progress health.
  required final pulumi.Input<String> resyncProgressHealth,

  /// The resync progress percentage.
  required final pulumi.Input<int> resyncProgressPercentage,

  /// A value indicating whether resync is required.
  required final pulumi.Input<String> resyncRequired,

  /// The resync state.
  required final pulumi.Input<String> resyncState,

  /// The resync transferred bytes from source VM to target for all selected disks on source VM.
  required final pulumi.Input<double> resyncTransferredBytes,

  /// The target datastore name.
  required final pulumi.Input<String> targetDataStoreName,

  /// The target VM name.
  required final pulumi.Input<String> targetVmName,

  /// The target vCenter Id.
  required final pulumi.Input<String> targetvCenterId,

  /// The network details.
  final pulumi.Input<List<InMageRcmFailbackNicDetailsResponse>?>? vmNics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureVirtualMachineId': azureVirtualMachineId,
      'discoveredVmDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmFailbackDiscoveredProtectedVmDetailsResponse,
            Map<String, dynamic>
          >(discoveredVmDetails, (value) => value.toMap()),
      'initialReplicationProcessedBytes': initialReplicationProcessedBytes,
      'initialReplicationProgressHealth': initialReplicationProgressHealth,
      'initialReplicationProgressPercentage':
          initialReplicationProgressPercentage,
      'initialReplicationTransferredBytes': initialReplicationTransferredBytes,
      'instanceType': instanceType,
      'internalIdentifier': internalIdentifier,
      'isAgentRegistrationSuccessfulAfterFailover':
          isAgentRegistrationSuccessfulAfterFailover,
      'lastPlannedFailoverStartTime': lastPlannedFailoverStartTime,
      'lastPlannedFailoverStatus': lastPlannedFailoverStatus,
      'lastUsedPolicyFriendlyName': lastUsedPolicyFriendlyName,
      'lastUsedPolicyId': lastUsedPolicyId,
      'logStorageAccountId': logStorageAccountId,
      'mobilityAgentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmFailbackMobilityAgentDetailsResponse,
            Map<String, dynamic>
          >(mobilityAgentDetails, (value) => value.toMap()),
      'multiVmGroupName': multiVmGroupName,
      'osType': osType,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmFailbackProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmFailbackProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reprotectAgentId': reprotectAgentId,
      'reprotectAgentName': reprotectAgentName,
      'resyncProcessedBytes': resyncProcessedBytes,
      'resyncProgressHealth': resyncProgressHealth,
      'resyncProgressPercentage': resyncProgressPercentage,
      'resyncRequired': resyncRequired,
      'resyncState': resyncState,
      'resyncTransferredBytes': resyncTransferredBytes,
      'targetDataStoreName': targetDataStoreName,
      'targetVmName': targetVmName,
      'targetvCenterId': targetvCenterId,
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmFailbackNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmFailbackNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureVirtualMachineId: pulumi.decodeInput(
        map['azureVirtualMachineId'],
        pulumi.decodeString,
      ),
      discoveredVmDetails: pulumi.decodeOptionalObjectInput(
        map['discoveredVmDetails'],
        InMageRcmFailbackDiscoveredProtectedVmDetailsResponse.fromMap,
      ),
      initialReplicationProcessedBytes: pulumi.decodeInput(
        map['initialReplicationProcessedBytes'],
        pulumi.decodeNumber,
      ),
      initialReplicationProgressHealth: pulumi.decodeInput(
        map['initialReplicationProgressHealth'],
        pulumi.decodeString,
      ),
      initialReplicationProgressPercentage: pulumi.decodeInput(
        map['initialReplicationProgressPercentage'],
        pulumi.decodeInt,
      ),
      initialReplicationTransferredBytes: pulumi.decodeInput(
        map['initialReplicationTransferredBytes'],
        pulumi.decodeNumber,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      internalIdentifier: pulumi.decodeInput(
        map['internalIdentifier'],
        pulumi.decodeString,
      ),
      isAgentRegistrationSuccessfulAfterFailover: pulumi.decodeInput(
        map['isAgentRegistrationSuccessfulAfterFailover'],
        pulumi.decodeBool,
      ),
      lastPlannedFailoverStartTime: pulumi.decodeInput(
        map['lastPlannedFailoverStartTime'],
        pulumi.decodeString,
      ),
      lastPlannedFailoverStatus: pulumi.decodeInput(
        map['lastPlannedFailoverStatus'],
        pulumi.decodeString,
      ),
      lastUsedPolicyFriendlyName: pulumi.decodeInput(
        map['lastUsedPolicyFriendlyName'],
        pulumi.decodeString,
      ),
      lastUsedPolicyId: pulumi.decodeInput(
        map['lastUsedPolicyId'],
        pulumi.decodeString,
      ),
      logStorageAccountId: pulumi.decodeInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      mobilityAgentDetails: pulumi.decodeOptionalObjectInput(
        map['mobilityAgentDetails'],
        InMageRcmFailbackMobilityAgentDetailsResponse.fromMap,
      ),
      multiVmGroupName: pulumi.decodeInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmFailbackProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      reprotectAgentId: pulumi.decodeInput(
        map['reprotectAgentId'],
        pulumi.decodeString,
      ),
      reprotectAgentName: pulumi.decodeInput(
        map['reprotectAgentName'],
        pulumi.decodeString,
      ),
      resyncProcessedBytes: pulumi.decodeInput(
        map['resyncProcessedBytes'],
        pulumi.decodeNumber,
      ),
      resyncProgressHealth: pulumi.decodeInput(
        map['resyncProgressHealth'],
        pulumi.decodeString,
      ),
      resyncProgressPercentage: pulumi.decodeInput(
        map['resyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      resyncRequired: pulumi.decodeInput(
        map['resyncRequired'],
        pulumi.decodeString,
      ),
      resyncState: pulumi.decodeInput(map['resyncState'], pulumi.decodeString),
      resyncTransferredBytes: pulumi.decodeInput(
        map['resyncTransferredBytes'],
        pulumi.decodeNumber,
      ),
      targetDataStoreName: pulumi.decodeInput(
        map['targetDataStoreName'],
        pulumi.decodeString,
      ),
      targetVmName: pulumi.decodeInput(
        map['targetVmName'],
        pulumi.decodeString,
      ),
      targetvCenterId: pulumi.decodeInput(
        map['targetvCenterId'],
        pulumi.decodeString,
      ),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageRcmFailbackNicDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
