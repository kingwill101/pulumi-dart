// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_rcm_disk_input.dart';
import 'in_mage_rcm_disks_default_input.dart';
import 'security_profile_properties.dart';
import 'user_created_resource_tag.dart';

/// InMageRcm specific enable protection input.
class const InMageRcmEnableProtectionInput({
  /// The default disk input.
  final pulumi.Input<InMageRcmDisksDefaultInput?>? disksDefault,

  /// The disks to include list.
  final pulumi.Input<List<InMageRcmDiskInput>?>? disksToInclude,

  /// The ARM Id of discovered machine.
  required final pulumi.Input<String> fabricDiscoveryMachineId,

  /// The class type.
  /// Expected value is 'InMageRcm'.
  required final pulumi.Input<String> instanceType,

  /// The license type.
  final pulumi.Input<dynamic>? licenseType,

  /// The license type for Linux VM's.
  final pulumi.Input<dynamic>? linuxLicenseType,

  /// The multi VM group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The process server Id.
  required final pulumi.Input<String> processServerId,

  /// The run-as account Id.
  final pulumi.Input<String?>? runAsAccountId,

  /// The tags for the seed managed disks.
  final pulumi.Input<List<UserCreatedResourceTag>?>? seedManagedDiskTags,

  /// The SQL Server license type.
  final pulumi.Input<dynamic>? sqlServerLicenseType,

  /// The target availability set ARM Id.
  final pulumi.Input<String?>? targetAvailabilitySetId,

  /// The target availability zone.
  final pulumi.Input<String?>? targetAvailabilityZone,

  /// The target boot diagnostics storage account ARM Id.
  final pulumi.Input<String?>? targetBootDiagnosticsStorageAccountId,

  /// The tags for the target managed disks.
  final pulumi.Input<List<UserCreatedResourceTag>?>? targetManagedDiskTags,

  /// The selected target network ARM Id.
  final pulumi.Input<String?>? targetNetworkId,

  /// The tags for the target NICs.
  final pulumi.Input<List<UserCreatedResourceTag>?>? targetNicTags,

  /// The target proximity placement group Id.
  final pulumi.Input<String?>? targetProximityPlacementGroupId,

  /// The target resource group ARM Id.
  required final pulumi.Input<String> targetResourceGroupId,

  /// The selected target subnet name.
  final pulumi.Input<String?>? targetSubnetName,

  /// The target VM name.
  final pulumi.Input<String?>? targetVmName,

  /// The target VM security profile.
  final pulumi.Input<SecurityProfileProperties?>? targetVmSecurityProfile,

  /// The target VM size.
  final pulumi.Input<String?>? targetVmSize,

  /// The target VM tags.
  final pulumi.Input<List<UserCreatedResourceTag>?>? targetVmTags,

  /// The selected test network ARM Id.
  final pulumi.Input<String?>? testNetworkId,

  /// The selected test subnet name.
  final pulumi.Input<String?>? testSubnetName,

  /// The OS name selected by user.
  final pulumi.Input<String?>? userSelectedOSName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disksDefault':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmDisksDefaultInput,
            Map<String, dynamic>
          >(disksDefault, (value) => value.toMap()),
      'disksToInclude':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageRcmDiskInput>,
            List<Map<String, dynamic>>
          >(
            disksToInclude,
            (value) =>
                pulumi.Input.encodeList<
                  InMageRcmDiskInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fabricDiscoveryMachineId': fabricDiscoveryMachineId,
      'instanceType': instanceType,
      'licenseType': ?licenseType,
      'linuxLicenseType': ?linuxLicenseType,
      'multiVmGroupName': ?multiVmGroupName,
      'processServerId': processServerId,
      'runAsAccountId': ?runAsAccountId,
      'seedManagedDiskTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTag>,
            List<Map<String, dynamic>>
          >(
            seedManagedDiskTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'targetAvailabilitySetId': ?targetAvailabilitySetId,
      'targetAvailabilityZone': ?targetAvailabilityZone,
      'targetBootDiagnosticsStorageAccountId':
          ?targetBootDiagnosticsStorageAccountId,
      'targetManagedDiskTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTag>,
            List<Map<String, dynamic>>
          >(
            targetManagedDiskTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetNetworkId': ?targetNetworkId,
      'targetNicTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTag>,
            List<Map<String, dynamic>>
          >(
            targetNicTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetProximityPlacementGroupId': ?targetProximityPlacementGroupId,
      'targetResourceGroupId': targetResourceGroupId,
      'targetSubnetName': ?targetSubnetName,
      'targetVmName': ?targetVmName,
      'targetVmSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileProperties,
            Map<String, dynamic>
          >(targetVmSecurityProfile, (value) => value.toMap()),
      'targetVmSize': ?targetVmSize,
      'targetVmTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserCreatedResourceTag>,
            List<Map<String, dynamic>>
          >(
            targetVmTags,
            (value) =>
                pulumi.Input.encodeList<
                  UserCreatedResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testNetworkId': ?testNetworkId,
      'testSubnetName': ?testSubnetName,
      'userSelectedOSName': ?userSelectedOSName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disksDefault: pulumi.decodeOptionalObjectInput(
        map['disksDefault'],
        InMageRcmDisksDefaultInput.fromMap,
      ),
      disksToInclude: pulumi.decodeOptionalInput(
        map['disksToInclude'],
        (value) => pulumi.decodeObjectList(value, InMageRcmDiskInput.fromMap),
      ),
      fabricDiscoveryMachineId: pulumi.decodeInput(
        map['fabricDiscoveryMachineId'],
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
      multiVmGroupName: pulumi.decodeOptionalInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      processServerId: pulumi.decodeInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      seedManagedDiskTags: pulumi.decodeOptionalInput(
        map['seedManagedDiskTags'],
        (value) =>
            pulumi.decodeObjectList(value, UserCreatedResourceTag.fromMap),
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
      targetManagedDiskTags: pulumi.decodeOptionalInput(
        map['targetManagedDiskTags'],
        (value) =>
            pulumi.decodeObjectList(value, UserCreatedResourceTag.fromMap),
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetNicTags: pulumi.decodeOptionalInput(
        map['targetNicTags'],
        (value) =>
            pulumi.decodeObjectList(value, UserCreatedResourceTag.fromMap),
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
        SecurityProfileProperties.fromMap,
      ),
      targetVmSize: pulumi.decodeOptionalInput(
        map['targetVmSize'],
        pulumi.decodeString,
      ),
      targetVmTags: pulumi.decodeOptionalInput(
        map['targetVmTags'],
        (value) =>
            pulumi.decodeObjectList(value, UserCreatedResourceTag.fromMap),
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
    );
  }
}
