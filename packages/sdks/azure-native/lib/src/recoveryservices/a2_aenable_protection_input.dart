// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_avm_disk_input_details.dart';
import 'a2_avm_managed_disk_input_details.dart';
import 'disk_encryption_info.dart';
import 'extended_location.dart';

/// A2A enable protection input.
class const A2AEnableProtectionInput({
  /// A value indicating whether the auto protection is enabled.
  final pulumi.Input<dynamic>? autoProtectionOfDataDisk,

  /// The recovery disk encryption information (for two pass flows).
  final pulumi.Input<DiskEncryptionInfo?>? diskEncryptionInfo,

  /// The fabric specific object Id of the virtual machine.
  required final pulumi.Input<String> fabricObjectId,

  /// The class type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// The multi vm group id.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi vm group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The replication protection cluster Id.
  final pulumi.Input<String?>? protectionClusterId,

  /// The recovery availability set Id.
  final pulumi.Input<String?>? recoveryAvailabilitySetId,

  /// The recovery availability zone.
  final pulumi.Input<String?>? recoveryAvailabilityZone,

  /// The recovery Azure virtual network ARM id.
  final pulumi.Input<String?>? recoveryAzureNetworkId,

  /// The boot diagnostic storage account.
  final pulumi.Input<String?>? recoveryBootDiagStorageAccountId,

  /// The recovery capacity reservation group Id.
  final pulumi.Input<String?>? recoveryCapacityReservationGroupId,

  /// The recovery cloud service Id. Valid for V1 scenarios.
  final pulumi.Input<String?>? recoveryCloudServiceId,

  /// The recovery container Id.
  final pulumi.Input<String?>? recoveryContainerId,

  /// The recovery extended location.
  final pulumi.Input<ExtendedLocation?>? recoveryExtendedLocation,

  /// The recovery proximity placement group Id.
  final pulumi.Input<String?>? recoveryProximityPlacementGroupId,

  /// The recovery resource group Id. Valid for V2 scenarios.
  final pulumi.Input<String?>? recoveryResourceGroupId,

  /// The recovery subnet name.
  final pulumi.Input<String?>? recoverySubnetName,

  /// The virtual machine scale set Id.
  final pulumi.Input<String?>? recoveryVirtualMachineScaleSetId,

  /// The list of vm disk details.
  final pulumi.Input<List<A2AVmDiskInputDetails>?>? vmDisks,

  /// The list of vm managed disk details.
  final pulumi.Input<List<A2AVmManagedDiskInputDetails>?>? vmManagedDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProtectionOfDataDisk': ?autoProtectionOfDataDisk,
      'diskEncryptionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionInfo,
            Map<String, dynamic>
          >(diskEncryptionInfo, (value) => value.toMap()),
      'fabricObjectId': fabricObjectId,
      'instanceType': instanceType,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'protectionClusterId': ?protectionClusterId,
      'recoveryAvailabilitySetId': ?recoveryAvailabilitySetId,
      'recoveryAvailabilityZone': ?recoveryAvailabilityZone,
      'recoveryAzureNetworkId': ?recoveryAzureNetworkId,
      'recoveryBootDiagStorageAccountId': ?recoveryBootDiagStorageAccountId,
      'recoveryCapacityReservationGroupId': ?recoveryCapacityReservationGroupId,
      'recoveryCloudServiceId': ?recoveryCloudServiceId,
      'recoveryContainerId': ?recoveryContainerId,
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
      'recoveryProximityPlacementGroupId': ?recoveryProximityPlacementGroupId,
      'recoveryResourceGroupId': ?recoveryResourceGroupId,
      'recoverySubnetName': ?recoverySubnetName,
      'recoveryVirtualMachineScaleSetId': ?recoveryVirtualMachineScaleSetId,
      'vmDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AVmDiskInputDetails>,
            List<Map<String, dynamic>>
          >(
            vmDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AVmDiskInputDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AVmManagedDiskInputDetails>,
            List<Map<String, dynamic>>
          >(
            vmManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AVmManagedDiskInputDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProtectionOfDataDisk: pulumi.decodeOptionalInput(
        map['autoProtectionOfDataDisk'],
        (value) => value,
      ),
      diskEncryptionInfo: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionInfo'],
        DiskEncryptionInfo.fromMap,
      ),
      fabricObjectId: pulumi.decodeInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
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
      protectionClusterId: pulumi.decodeOptionalInput(
        map['protectionClusterId'],
        pulumi.decodeString,
      ),
      recoveryAvailabilitySetId: pulumi.decodeOptionalInput(
        map['recoveryAvailabilitySetId'],
        pulumi.decodeString,
      ),
      recoveryAvailabilityZone: pulumi.decodeOptionalInput(
        map['recoveryAvailabilityZone'],
        pulumi.decodeString,
      ),
      recoveryAzureNetworkId: pulumi.decodeOptionalInput(
        map['recoveryAzureNetworkId'],
        pulumi.decodeString,
      ),
      recoveryBootDiagStorageAccountId: pulumi.decodeOptionalInput(
        map['recoveryBootDiagStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryCapacityReservationGroupId: pulumi.decodeOptionalInput(
        map['recoveryCapacityReservationGroupId'],
        pulumi.decodeString,
      ),
      recoveryCloudServiceId: pulumi.decodeOptionalInput(
        map['recoveryCloudServiceId'],
        pulumi.decodeString,
      ),
      recoveryContainerId: pulumi.decodeOptionalInput(
        map['recoveryContainerId'],
        pulumi.decodeString,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocation.fromMap,
      ),
      recoveryProximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['recoveryProximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      recoveryResourceGroupId: pulumi.decodeOptionalInput(
        map['recoveryResourceGroupId'],
        pulumi.decodeString,
      ),
      recoverySubnetName: pulumi.decodeOptionalInput(
        map['recoverySubnetName'],
        pulumi.decodeString,
      ),
      recoveryVirtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['recoveryVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      vmDisks: pulumi.decodeOptionalInput(
        map['vmDisks'],
        (value) =>
            pulumi.decodeObjectList(value, A2AVmDiskInputDetails.fromMap),
      ),
      vmManagedDisks: pulumi.decodeOptionalInput(
        map['vmManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AVmManagedDiskInputDetails.fromMap,
        ),
      ),
    );
  }
}
