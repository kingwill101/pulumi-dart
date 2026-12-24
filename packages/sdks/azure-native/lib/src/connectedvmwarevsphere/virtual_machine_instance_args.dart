// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'hardware_profile.dart';
import 'infrastructure_profile.dart';
import 'network_profile.dart';
import 'os_profile_for_vminstance.dart';
import 'placement_profile.dart';
import 'security_profile.dart';
import 'storage_profile.dart';

/// {@template pulumi_connectedvmwarevsphere_virtual_machine_instance_args_doc}
/// The set of arguments for VirtualMachineInstance.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_virtual_machine_instance_args_doc}
class const VirtualMachineInstanceArgs({
  /// Gets or sets the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Hardware properties.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// Gets the infrastructure profile.
  final pulumi.Input<InfrastructureProfile?>? infrastructureProfile,

  /// Network properties.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// OS properties.
  final pulumi.Input<OsProfileForVMInstance?>? osProfile,

  /// Placement properties.
  final pulumi.Input<PlacementProfile?>? placementProfile,

  /// The fully qualified Azure Resource manager identifier of the Hybrid Compute machine resource to be extended.
  required final pulumi.Input<String> resourceUri,

  /// Gets the security profile.
  final pulumi.Input<SecurityProfile?>? securityProfile,

  /// Storage properties.
  final pulumi.Input<StorageProfile?>? storageProfile,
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
      'placementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementProfile,
            Map<String, dynamic>
          >(placementProfile, (value) => value.toMap()),
      'resourceUri': resourceUri,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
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
      placementProfile: pulumi.decodeOptionalObjectInput(
        map['placementProfile'],
        PlacementProfile.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
    );
  }
}
