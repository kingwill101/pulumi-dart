// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';
import 'in_mage_agent_details_response.dart';
import 'in_mage_protected_disk_details_response.dart';
import 'initial_replication_details_response.dart';
import 'osdisk_details_response.dart';
import 'vmnic_details_response.dart';

/// InMage provider specific settings.
class const InMageReplicationDetailsResponse({
  /// The active location of the VM. If the VM is being protected from Azure, this field will take values from { Azure, OnPrem }. If the VM is being protected between two data-centers, this field will be OnPrem always.
  final pulumi.Input<String?>? activeSiteType,

  /// The agent details.
  final pulumi.Input<InMageAgentDetailsResponse?>? agentDetails,

  /// A value indicating the underlying Azure storage account. If the VM is not running in Azure, this value shall be set to null.
  final pulumi.Input<String?>? azureStorageAccountId,

  /// The compressed data change rate in MB.
  final pulumi.Input<double?>? compressedDataRateInMB,

  /// The collection of Consistency points.
  final pulumi.Input<Map<String, String>?>? consistencyPoints,

  /// The datastores of the on-premise machine Value can be list of strings that contain datastore names.
  final pulumi.Input<List<String>?>? datastores,

  /// A value indicating the discovery type of the machine.
  final pulumi.Input<String?>? discoveryType,

  /// A value indicating whether any disk is resized for this VM.
  final pulumi.Input<String?>? diskResized,

  /// The infrastructure VM Id.
  final pulumi.Input<String?>? infrastructureVmId,

  /// Gets the Instance type.
  /// Expected value is 'InMage'.
  required final pulumi.Input<String> instanceType,

  /// The source IP address.
  final pulumi.Input<String?>? ipAddress,

  /// A value indicating whether additional IR stats are available or not.
  final pulumi.Input<bool?>? isAdditionalStatsAvailable,

  /// The last heartbeat received from the source server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The last RPO calculated time.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// The last update time received from on-prem components.
  final pulumi.Input<String?>? lastUpdateReceivedTime,

  /// The master target Id.
  final pulumi.Input<String?>? masterTargetId,

  /// The multi vm group Id, if any.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi vm group name, if any.
  final pulumi.Input<String?>? multiVmGroupName,

  /// A value indicating whether the multi vm sync is enabled or disabled.
  final pulumi.Input<String?>? multiVmSyncStatus,

  /// The OS details.
  final pulumi.Input<OSDiskDetailsResponse?>? osDetails,

  /// The OS Version of the protected item.
  final pulumi.Input<String?>? osVersion,

  /// The process server Id.
  final pulumi.Input<String?>? processServerId,

  /// The list of protected disks.
  final pulumi.Input<List<InMageProtectedDiskDetailsResponse>?>? protectedDisks,

  /// The protection stage.
  final pulumi.Input<String?>? protectionStage,

  /// A value indicating whether the source server requires a restart after update.
  final pulumi.Input<String?>? rebootAfterUpdateStatus,

  /// The replica id of the protected item.
  final pulumi.Input<String?>? replicaId,

  /// The resync details of the machine.
  final pulumi.Input<InitialReplicationDetailsResponse?>? resyncDetails,

  /// The retention window end time.
  final pulumi.Input<String?>? retentionWindowEnd,

  /// The retention window start time.
  final pulumi.Input<String?>? retentionWindowStart,

  /// The RPO in seconds.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The CPU count of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmCpuCount,

  /// The RAM size of the VM on the primary side.
  final pulumi.Input<int?>? sourceVmRamSizeInMB,

  /// The total transferred data in bytes.
  final pulumi.Input<double?>? totalDataTransferred,

  /// The progress health.
  final pulumi.Input<String?>? totalProgressHealth,

  /// The uncompressed data change rate in MB.
  final pulumi.Input<double?>? uncompressedDataRateInMB,

  /// The vCenter infrastructure Id.
  final pulumi.Input<String?>? vCenterInfrastructureId,

  /// The validation errors of the on-premise machine Value can be list of validation errors.
  final pulumi.Input<List<HealthErrorResponse>?>? validationErrors,

  /// The virtual machine Id.
  final pulumi.Input<String?>? vmId,

  /// The PE Network details.
  final pulumi.Input<List<VMNicDetailsResponse>?>? vmNics,

  /// The protection state for the vm.
  final pulumi.Input<String?>? vmProtectionState,

  /// The protection state description for the vm.
  final pulumi.Input<String?>? vmProtectionStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeSiteType': ?activeSiteType,
      'agentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageAgentDetailsResponse,
            Map<String, dynamic>
          >(agentDetails, (value) => value.toMap()),
      'azureStorageAccountId': ?azureStorageAccountId,
      'compressedDataRateInMB': ?compressedDataRateInMB,
      'consistencyPoints': ?consistencyPoints,
      'datastores': ?datastores,
      'discoveryType': ?discoveryType,
      'diskResized': ?diskResized,
      'infrastructureVmId': ?infrastructureVmId,
      'instanceType': instanceType,
      'ipAddress': ?ipAddress,
      'isAdditionalStatsAvailable': ?isAdditionalStatsAvailable,
      'lastHeartbeat': ?lastHeartbeat,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'lastUpdateReceivedTime': ?lastUpdateReceivedTime,
      'masterTargetId': ?masterTargetId,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'multiVmSyncStatus': ?multiVmSyncStatus,
      'osDetails':
          ?pulumi.Input.mapOptionalInputValue<
            OSDiskDetailsResponse,
            Map<String, dynamic>
          >(osDetails, (value) => value.toMap()),
      'osVersion': ?osVersion,
      'processServerId': ?processServerId,
      'protectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageProtectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InMageProtectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectionStage': ?protectionStage,
      'rebootAfterUpdateStatus': ?rebootAfterUpdateStatus,
      'replicaId': ?replicaId,
      'resyncDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InitialReplicationDetailsResponse,
            Map<String, dynamic>
          >(resyncDetails, (value) => value.toMap()),
      'retentionWindowEnd': ?retentionWindowEnd,
      'retentionWindowStart': ?retentionWindowStart,
      'rpoInSeconds': ?rpoInSeconds,
      'sourceVmCpuCount': ?sourceVmCpuCount,
      'sourceVmRamSizeInMB': ?sourceVmRamSizeInMB,
      'totalDataTransferred': ?totalDataTransferred,
      'totalProgressHealth': ?totalProgressHealth,
      'uncompressedDataRateInMB': ?uncompressedDataRateInMB,
      'vCenterInfrastructureId': ?vCenterInfrastructureId,
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmId': ?vmId,
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  VMNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmProtectionState': ?vmProtectionState,
      'vmProtectionStateDescription': ?vmProtectionStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeSiteType: pulumi.decodeOptionalInput(
        map['activeSiteType'],
        pulumi.decodeString,
      ),
      agentDetails: pulumi.decodeOptionalObjectInput(
        map['agentDetails'],
        InMageAgentDetailsResponse.fromMap,
      ),
      azureStorageAccountId: pulumi.decodeOptionalInput(
        map['azureStorageAccountId'],
        pulumi.decodeString,
      ),
      compressedDataRateInMB: pulumi.decodeOptionalInput(
        map['compressedDataRateInMB'],
        pulumi.decodeNumber,
      ),
      consistencyPoints: pulumi.decodeOptionalInput(
        map['consistencyPoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      datastores: pulumi.decodeOptionalInput(
        map['datastores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      discoveryType: pulumi.decodeOptionalInput(
        map['discoveryType'],
        pulumi.decodeString,
      ),
      diskResized: pulumi.decodeOptionalInput(
        map['diskResized'],
        pulumi.decodeString,
      ),
      infrastructureVmId: pulumi.decodeOptionalInput(
        map['infrastructureVmId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      isAdditionalStatsAvailable: pulumi.decodeOptionalInput(
        map['isAdditionalStatsAvailable'],
        pulumi.decodeBool,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      lastUpdateReceivedTime: pulumi.decodeOptionalInput(
        map['lastUpdateReceivedTime'],
        pulumi.decodeString,
      ),
      masterTargetId: pulumi.decodeOptionalInput(
        map['masterTargetId'],
        pulumi.decodeString,
      ),
      multiVmGroupId: pulumi.decodeOptionalInput(
        map['multiVmGroupId'],
        pulumi.decodeString,
      ),
      multiVmGroupName: pulumi.decodeOptionalInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      multiVmSyncStatus: pulumi.decodeOptionalInput(
        map['multiVmSyncStatus'],
        pulumi.decodeString,
      ),
      osDetails: pulumi.decodeOptionalObjectInput(
        map['osDetails'],
        OSDiskDetailsResponse.fromMap,
      ),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      processServerId: pulumi.decodeOptionalInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      protectedDisks: pulumi.decodeOptionalInput(
        map['protectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageProtectedDiskDetailsResponse.fromMap,
        ),
      ),
      protectionStage: pulumi.decodeOptionalInput(
        map['protectionStage'],
        pulumi.decodeString,
      ),
      rebootAfterUpdateStatus: pulumi.decodeOptionalInput(
        map['rebootAfterUpdateStatus'],
        pulumi.decodeString,
      ),
      replicaId: pulumi.decodeOptionalInput(
        map['replicaId'],
        pulumi.decodeString,
      ),
      resyncDetails: pulumi.decodeOptionalObjectInput(
        map['resyncDetails'],
        InitialReplicationDetailsResponse.fromMap,
      ),
      retentionWindowEnd: pulumi.decodeOptionalInput(
        map['retentionWindowEnd'],
        pulumi.decodeString,
      ),
      retentionWindowStart: pulumi.decodeOptionalInput(
        map['retentionWindowStart'],
        pulumi.decodeString,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
      sourceVmCpuCount: pulumi.decodeOptionalInput(
        map['sourceVmCpuCount'],
        pulumi.decodeInt,
      ),
      sourceVmRamSizeInMB: pulumi.decodeOptionalInput(
        map['sourceVmRamSizeInMB'],
        pulumi.decodeInt,
      ),
      totalDataTransferred: pulumi.decodeOptionalInput(
        map['totalDataTransferred'],
        pulumi.decodeNumber,
      ),
      totalProgressHealth: pulumi.decodeOptionalInput(
        map['totalProgressHealth'],
        pulumi.decodeString,
      ),
      uncompressedDataRateInMB: pulumi.decodeOptionalInput(
        map['uncompressedDataRateInMB'],
        pulumi.decodeNumber,
      ),
      vCenterInfrastructureId: pulumi.decodeOptionalInput(
        map['vCenterInfrastructureId'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeOptionalInput(
        map['validationErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) => pulumi.decodeObjectList(value, VMNicDetailsResponse.fromMap),
      ),
      vmProtectionState: pulumi.decodeOptionalInput(
        map['vmProtectionState'],
        pulumi.decodeString,
      ),
      vmProtectionStateDescription: pulumi.decodeOptionalInput(
        map['vmProtectionStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
