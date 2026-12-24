// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vreplica_azure_disk_input_details.dart';
import 'security_profile_properties.dart';

/// HyperVReplicaAzure specific enable protection input.
class const HyperVReplicaAzureEnableProtectionInput({
  /// The DiskEncryptionSet ARM Id.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk type.
  final pulumi.Input<dynamic>? diskType,

  /// The list of VHD Ids of disks to be protected.
  final pulumi.Input<List<String>?>? disksToInclude,

  /// The disks to include list for managed disks.
  final pulumi.Input<List<HyperVReplicaAzureDiskInputDetails>?>?
  disksToIncludeForManagedDisks,

  /// The selected option to enable RDP\SSH on target vm after failover. String value of SrsDataContract.EnableRDPOnTargetOption enum.
  final pulumi.Input<String?>? enableRdpOnTargetOption,

  /// The Hyper-V host VM Id.
  final pulumi.Input<String?>? hvHostVmId,

  /// The class type.
  /// Expected value is 'HyperVReplicaAzure'.
  required final pulumi.Input<String> instanceType,

  /// License type.
  final pulumi.Input<dynamic>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<dynamic>? linuxLicenseType,

  /// The storage account to be used for logging during replication.
  final pulumi.Input<String?>? logStorageAccountId,

  /// The OS type associated with VM.
  final pulumi.Input<String?>? osType,

  /// The tags for the seed managed disks.
  final pulumi.Input<Map<String, String>?>? seedManagedDiskTags,

  /// The SQL Server license type.
  final pulumi.Input<dynamic>? sqlServerLicenseType,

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

  /// The storage account Id.
  final pulumi.Input<String?>? targetStorageAccountId,

  /// The target VM security profile.
  final pulumi.Input<SecurityProfileProperties?>? targetVmSecurityProfile,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,

  /// A value indicating whether managed disks should be used during failover.
  final pulumi.Input<String?>? useManagedDisks,

  /// A value indicating whether managed disks should be used during replication.
  final pulumi.Input<String?>? useManagedDisksForReplication,

  /// The OS name selected by user.
  final pulumi.Input<String?>? userSelectedOSName,

  /// The OS disk VHD id associated with VM.
  final pulumi.Input<String?>? vhdId,

  /// The VM Name.
  final pulumi.Input<String?>? vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskType': ?diskType,
      'disksToInclude': ?disksToInclude,
      'disksToIncludeForManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperVReplicaAzureDiskInputDetails>,
            List<Map<String, dynamic>>
          >(
            disksToIncludeForManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  HyperVReplicaAzureDiskInputDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableRdpOnTargetOption': ?enableRdpOnTargetOption,
      'hvHostVmId': ?hvHostVmId,
      'instanceType': instanceType,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'logStorageAccountId': ?logStorageAccountId,
      'osType': ?osType,
      'seedManagedDiskTags': ?seedManagedDiskTags,
      'sqlServerLicenseType': ?sqlServerLicenseType,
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
      'targetStorageAccountId': ?targetStorageAccountId,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileProperties,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmSize': ?targetVmSize,
      'targetVmTags': ?targetVmTags,
      'useManagedDisks': ?useManagedDisks,
      'useManagedDisksForReplication': ?useManagedDisksForReplication,
      'userSelectedOSName': ?userSelectedOSName,
      'vhdId': ?vhdId,
      'vmName': ?vmName,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disksToIncludeForManagedDisks: pulumi.decodeOptionalInput(
        map['disksToIncludeForManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperVReplicaAzureDiskInputDetails.fromMap,
        ),
      ),
      enableRdpOnTargetOption: pulumi.decodeOptionalInput(
        map['enableRdpOnTargetOption'],
        pulumi.decodeString,
      ),
      hvHostVmId: pulumi.decodeOptionalInput(
        map['hvHostVmId'],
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
      linuxLicenseType: pulumi.decodeOptionalInput(
        map['linuxLicenseType'],
        (value) => value,
      ),
      logStorageAccountId: pulumi.decodeOptionalInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      seedManagedDiskTags: pulumi.decodeOptionalInput(
        map['seedManagedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sqlServerLicenseType: pulumi.decodeOptionalInput(
        map['sqlServerLicenseType'],
        (value) => value,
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
      targetStorageAccountId: pulumi.decodeOptionalInput(
        map['targetStorageAccountId'],
        pulumi.decodeString,
      ),
      targetVmSecurityProfile: pulumi.decodeOptionalObjectInput(
        map['targetVmSecurityProfile'],
        SecurityProfileProperties.fromMap,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useManagedDisks: pulumi.decodeOptionalInput(
        map['useManagedDisks'],
        pulumi.decodeString,
      ),
      useManagedDisksForReplication: pulumi.decodeOptionalInput(
        map['useManagedDisksForReplication'],
        pulumi.decodeString,
      ),
      userSelectedOSName: pulumi.decodeOptionalInput(
        map['userSelectedOSName'],
        pulumi.decodeString,
      ),
      vhdId: pulumi.decodeOptionalInput(map['vhdId'], pulumi.decodeString),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
    );
  }
}
