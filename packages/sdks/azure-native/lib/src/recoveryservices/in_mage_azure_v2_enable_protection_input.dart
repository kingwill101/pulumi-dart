// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_azure_v2_disk_input_details.dart';

/// VMware Azure specific enable protection input.
class const InMageAzureV2EnableProtectionInput({
  /// The DiskEncryptionSet ARM Id.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk type.
  final pulumi.Input<dynamic>? diskType,

  /// The disks to include list.
  final pulumi.Input<List<InMageAzureV2DiskInputDetails>?>? disksToInclude,

  /// The selected option to enable RDP\SSH on target VM after failover. String value of SrsDataContract.EnableRDPOnTargetOption enum.
  final pulumi.Input<String?>? enableRdpOnTargetOption,

  /// The class type.
  /// Expected value is 'InMageAzureV2'.
  required final pulumi.Input<String> instanceType,

  /// License type.
  final pulumi.Input<dynamic>? licenseType,

  /// The storage account to be used for logging during replication.
  final pulumi.Input<String?>? logStorageAccountId,

  /// The Master target Id.
  final pulumi.Input<String?>? masterTargetId,

  /// The multi VM group Id.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi VM group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The Process Server Id.
  final pulumi.Input<String?>? processServerId,

  /// The CS account Id.
  final pulumi.Input<String?>? runAsAccountId,

  /// The tags for the seed managed disks.
  final pulumi.Input<Map<String, String>?>? seedManagedDiskTags,

  /// The SQL Server license type.
  final pulumi.Input<dynamic>? sqlServerLicenseType,

  /// The storage account Id.
  final pulumi.Input<String?>? storageAccountId,

  /// The target availability set ARM Id for resource manager deployment.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The selected target Azure network Id.
  final pulumi.Input<String?>? targetAzureNetworkId,

  /// The selected target Azure subnet Id.
  final pulumi.Input<String?>? targetAzureSubnetId,

  /// The Id of the target resource group (for classic deployment) in which the failover VM is to be created.
  final pulumi.Input<String?>? targetAzureV1ResourceGroupId,

  /// The Id of the target resource group (for resource manager deployment) in which the failover VM is to be created.
  final pulumi.Input<String?>? targetAzureV2ResourceGroupId,

  /// The target azure VM Name.
  final pulumi.Input<String?>? targetAzureVmName,

  /// The tags for the target managed disks.
  final pulumi.Input<Map<String, String>?>? targetManagedDiskTags,

  /// The tags for the target NICs.
  final pulumi.Input<Map<String, String>?>? targetNicTags,

  /// The proximity placement group ARM Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskType': ?diskType,
      'disksToInclude':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageAzureV2DiskInputDetails>,
            List<Map<String, dynamic>>
          >(
            disksToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  InMageAzureV2DiskInputDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableRdpOnTargetOption': ?enableRdpOnTargetOption,
      'instanceType': instanceType,
      'licenseType': ?licenseType,
      'logStorageAccountId': ?logStorageAccountId,
      'masterTargetId': ?masterTargetId,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'processServerId': ?processServerId,
      'runAsAccountId': ?runAsAccountId,
      'seedManagedDiskTags': ?seedManagedDiskTags,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'storageAccountId': ?storageAccountId,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetAzureNetworkId': ?targetAzureNetworkId,
      'targetAzureSubnetId': ?targetAzureSubnetId,
      'targetAzureV1ResourceGroupId': ?targetAzureV1ResourceGroupId,
      'targetAzureV2ResourceGroupId': ?targetAzureV2ResourceGroupId,
      'targetAzureVmName': ?targetAzureVmName,
      'targetManagedDiskTags': ?targetManagedDiskTags,
      'targetNicTags': ?targetNicTags,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetVmSize': ?targetVmSize,
      'targetVmTags': ?targetVmTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeOptionalInput(map['diskType'], (value) => value),
      disksToInclude: pulumi.decodeOptionalInput(
        map['disksToInclude'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageAzureV2DiskInputDetails.fromMap,
        ),
      ),
      enableRdpOnTargetOption: pulumi.decodeOptionalInput(
        map['enableRdpOnTargetOption'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        (value) => value,
      ),
      logStorageAccountId: pulumi.decodeOptionalInput(
        map['logStorageAccountId'],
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
      processServerId: pulumi.decodeOptionalInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      seedManagedDiskTags: pulumi.decodeOptionalInput(
        map['seedManagedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sqlServerLicenseType: pulumi.decodeOptionalInput(
        map['sqlServerLicenseType'],
        (value) => value,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      targetAvailabilitySetId: pulumi.decodeOptionalInput(
        map['targetAvailabilitySetId'],
        pulumi.decodeString,
      ),
      targetAvailabilityZone: pulumi.decodeOptionalInput(
        map['targetAvailabilityZone'],
        pulumi.decodeString,
      ),
      targetAzureNetworkId: pulumi.decodeOptionalInput(
        map['targetAzureNetworkId'],
        pulumi.decodeString,
      ),
      targetAzureSubnetId: pulumi.decodeOptionalInput(
        map['targetAzureSubnetId'],
        pulumi.decodeString,
      ),
      targetAzureV1ResourceGroupId: pulumi.decodeOptionalInput(
        map['targetAzureV1ResourceGroupId'],
        pulumi.decodeString,
      ),
      targetAzureV2ResourceGroupId: pulumi.decodeOptionalInput(
        map['targetAzureV2ResourceGroupId'],
        pulumi.decodeString,
      ),
      targetAzureVmName: pulumi.decodeOptionalInput(
        map['targetAzureVmName'],
        pulumi.decodeString,
      ),
      targetManagedDiskTags: pulumi.decodeOptionalInput(
        map['targetManagedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['targetProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
