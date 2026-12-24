// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cbt_disk_input.dart';
import 'vmware_cbt_security_profile_properties.dart';

/// VMwareCbt specific enable migration input.
class const VMwareCbtEnableMigrationInput({
  /// The confidential VM key vault Id for ADE installation.
  final pulumi.Input<String?>? confidentialVmKeyVaultId,

  /// The data mover run as account Id.
  required final pulumi.Input<String> dataMoverRunAsAccountId,

  /// The disks to include list.
  required final pulumi.Input<List<VMwareCbtDiskInput>> disksToInclude,

  /// The class type.
  /// Expected value is 'VMwareCbt'.
  required final pulumi.Input<String> instanceType,

  /// License type.
  final pulumi.Input<dynamic>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<dynamic>? linuxLicenseType,

  /// A value indicating whether auto resync is to be done.
  final pulumi.Input<String?>? performAutoResync,

  /// A value indicating whether bulk SQL RP registration to be done.
  final pulumi.Input<String?>? performSqlBulkRegistration,

  /// The tags for the seed disks.
  final pulumi.Input<Map<String, String>?>? seedDiskTags,

  /// The snapshot run as account Id.
  required final pulumi.Input<String> snapshotRunAsAccountId,

  /// The SQL Server license type.
  final pulumi.Input<dynamic>? sqlServerLicenseType,

  /// The target availability set ARM Id.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The target boot diagnostics storage account ARM Id.
  final pulumi.Input<String?>? targetBootDiagnosticsStorageAccountId,

  /// The tags for the target disks.
  final pulumi.Input<Map<String, String>?>? targetDiskTags,

  /// The target network ARM Id.
  required final pulumi.Input<String> targetNetworkId,

  /// The tags for the target NICs.
  final pulumi.Input<Map<String, String>?>? targetNicTags,

  /// The target proximity placement group ARM Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target resource group ARM Id.
  required final pulumi.Input<String> targetResourceGroupId,

  /// The target subnet name.
  final pulumi.Input<String?>? targetSubnetName,

  /// The target VM name.
  final pulumi.Input<String?>? targetVmName,

  /// The target VM security profile.
  final pulumi.Input<VMwareCbtSecurityProfileProperties?>?
  targetVmSecurityProfile,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<Map<String, String>?>? targetVmTags,

  /// The selected test network ARM Id.
  final pulumi.Input<String?>? testNetworkId,

  /// The selected test subnet name.
  final pulumi.Input<String?>? testSubnetName,

  /// The OS name selected by user.
  final pulumi.Input<String?>? userSelectedOSName,

  /// The ARM Id of the VM discovered in VMware.
  required final pulumi.Input<String> vmwareMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialVmKeyVaultId': ?confidentialVmKeyVaultId,
      'dataMoverRunAsAccountId': dataMoverRunAsAccountId,
      'disksToInclude':
          pulumi.Input.mapInputValue<
            List<VMwareCbtDiskInput>,
            List<Map<String, dynamic>>
          >(
            disksToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareCbtDiskInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'performAutoResync': ?performAutoResync,
      'performSqlBulkRegistration': ?performSqlBulkRegistration,
      'seedDiskTags': ?seedDiskTags,
      'snapshotRunAsAccountId': snapshotRunAsAccountId,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetBootDiagnosticsStorageAccountId':
          ?targetBootDiagnosticsStorageAccountId,
      'targetDiskTags': ?targetDiskTags,
      'targetNetworkId': targetNetworkId,
      'targetNicTags': ?targetNicTags,
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetSubnetName': ?targetSubnetName,
      'targetVmName': ?targetVmName,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareCbtSecurityProfileProperties,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmSize': ?targetVmSize,
      'targetVmTags': ?targetVmTags,
      'testNetworkId': ?testNetworkId,
      'testSubnetName': ?testSubnetName,
      'userSelectedOSName': ?userSelectedOSName,
      'vmwareMachineId': vmwareMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialVmKeyVaultId: pulumi.decodeOptionalInput(
        map['confidentialVmKeyVaultId'],
        pulumi.decodeString,
      ),
      dataMoverRunAsAccountId: pulumi.decodeInput(
        map['dataMoverRunAsAccountId'],
        pulumi.decodeString,
      ),
      disksToInclude: pulumi.decodeInput(
        map['disksToInclude'],
        (value) => pulumi.decodeObjectList(value, VMwareCbtDiskInput.fromMap),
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
      performAutoResync: pulumi.decodeOptionalInput(
        map['performAutoResync'],
        pulumi.decodeString,
      ),
      performSqlBulkRegistration: pulumi.decodeOptionalInput(
        map['performSqlBulkRegistration'],
        pulumi.decodeString,
      ),
      seedDiskTags: pulumi.decodeOptionalInput(
        map['seedDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      snapshotRunAsAccountId: pulumi.decodeInput(
        map['snapshotRunAsAccountId'],
        pulumi.decodeString,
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
      targetBootDiagnosticsStorageAccountId: pulumi.decodeOptionalInput(
        map['targetBootDiagnosticsStorageAccountId'],
        pulumi.decodeString,
      ),
      targetDiskTags: pulumi.decodeOptionalInput(
        map['targetDiskTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetNetworkId: pulumi.decodeInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['targetProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      targetResourceGroupId: pulumi.decodeInput(
        map['targetResourceGroupId'],
        pulumi.decodeString,
      ),
      targetSubnetName: pulumi.decodeOptionalInput(
        map['targetSubnetName'],
        pulumi.decodeString,
      ),
      targetVmName: pulumi.decodeOptionalInput(
        map['targetVmName'],
        pulumi.decodeString,
      ),
      targetVmSecurityProfile: pulumi.decodeOptionalObjectInput(
        map['targetVmSecurityProfile'],
        VMwareCbtSecurityProfileProperties.fromMap,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
      testSubnetName: pulumi.decodeOptionalInput(
        map['testSubnetName'],
        pulumi.decodeString,
      ),
      userSelectedOSName: pulumi.decodeOptionalInput(
        map['userSelectedOSName'],
        pulumi.decodeString,
      ),
      vmwareMachineId: pulumi.decodeInput(
        map['vmwareMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
