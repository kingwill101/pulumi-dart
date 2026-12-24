// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'hardware_profile.dart';
import 'infrastructure_profile.dart';
import 'network_profile.dart';
import 'os_profile_for_vminstance.dart';
import 'storage_profile.dart';
import 'virtual_machine_instance_properties_availability_sets.dart';

/// {@template pulumi_scvmm_virtual_machine_instance_args_doc}
/// The set of arguments for VirtualMachineInstance.
/// {@endtemplate}
/// {@macro pulumi_scvmm_virtual_machine_instance_args_doc}
class const VirtualMachineInstanceArgs({
  /// Availability Sets in vm.
  final pulumi.Input<List<VirtualMachineInstancePropertiesAvailabilitySets>?>?
  availabilitySets,

  /// Gets or sets the extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Hardware properties.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// Gets the infrastructure profile.
  final pulumi.Input<InfrastructureProfile?>? infrastructureProfile,

  /// Network properties.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// OS properties.
  final pulumi.Input<OsProfileForVMInstance?>? osProfile,

  /// The fully qualified Azure Resource manager identifier of the Hybrid Compute machine resource to be extended.
  required final pulumi.Input<String> resourceUri,

  /// Storage properties.
  final pulumi.Input<StorageProfile?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineInstancePropertiesAvailabilitySets>,
            List<Map<String, dynamic>>
          >(
            availabilitySets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineInstancePropertiesAvailabilitySets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'infrastructureProfile':
          ?pulumi.Input.mapOptionalInputValue<
            InfrastructureProfile,
            Map<String, dynamic>
          >(infrastructureProfile, (value) => value.toMap()),
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OsProfileForVMInstance,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'resourceUri': resourceUri,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySets: pulumi.decodeOptionalInput(
        map['availabilitySets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineInstancePropertiesAvailabilitySets.fromMap,
        ),
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        HardwareProfile.fromMap,
      ),
      infrastructureProfile: pulumi.decodeOptionalObjectInput(
        map['infrastructureProfile'],
        InfrastructureProfile.fromMap,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfileForVMInstance.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
    );
  }
}
