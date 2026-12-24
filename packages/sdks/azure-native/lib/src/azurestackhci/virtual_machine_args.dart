// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'identity.dart';
import 'virtual_machine_properties_hardware_profile.dart';
import 'virtual_machine_properties_network_profile.dart';
import 'virtual_machine_properties_os_profile.dart';
import 'virtual_machine_properties_security_profile.dart';
import 'virtual_machine_properties_storage_profile.dart';

/// {@template pulumi_azurestackhci_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// HardwareProfile - Specifies the hardware settings for the virtual machine.
  final pulumi.Input<VirtualMachinePropertiesHardwareProfile?>? hardwareProfile,

  /// Identity for the resource.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// NetworkProfile - describes the network configuration the virtual machine
  final pulumi.Input<VirtualMachinePropertiesNetworkProfile?>? networkProfile,

  /// OsProfile - describes the configuration of the operating system and sets login data
  final pulumi.Input<VirtualMachinePropertiesOsProfile?>? osProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SecurityProfile - Specifies the security settings for the virtual machine.
  final pulumi.Input<VirtualMachinePropertiesSecurityProfile?>? securityProfile,

  /// StorageProfile - contains information about the disks and storage information for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesStorageProfile?>? storageProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual machine
  final pulumi.Input<String?>? virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesHardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesOsProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
      'virtualMachineName': ?virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        VirtualMachinePropertiesHardwareProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        VirtualMachinePropertiesNetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        VirtualMachinePropertiesOsProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VirtualMachinePropertiesSecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        VirtualMachinePropertiesStorageProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineName: pulumi.decodeOptionalInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
