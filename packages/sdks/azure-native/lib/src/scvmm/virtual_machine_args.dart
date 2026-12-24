// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'checkpoint.dart';
import 'extended_location.dart';
import 'guest_agent_profile.dart';
import 'hardware_profile.dart';
import 'identity.dart';
import 'network_profile.dart';
import 'os_profile.dart';
import 'storage_profile.dart';
import 'virtual_machine_properties_availability_sets.dart';

/// {@template pulumi_scvmm_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_scvmm_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// Availability Sets in vm.
  final pulumi.Input<List<VirtualMachinePropertiesAvailabilitySets>?>?
  availabilitySets,

  /// Type of checkpoint supported for the vm.
  final pulumi.Input<String?>? checkpointType,

  /// Checkpoints in the vm.
  final pulumi.Input<List<Checkpoint>?>? checkpoints,

  /// ARM Id of the cloud resource to use for deploying the vm.
  final pulumi.Input<String?>? cloudId,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Gets or sets the generation for the vm.
  final pulumi.Input<int?>? generation,

  /// Guest agent status properties.
  final pulumi.Input<GuestAgentProfile?>? guestAgentProfile,

  /// Hardware properties.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// Gets or sets the inventory Item ID for the resource.
  final pulumi.Input<String?>? inventoryItemId,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// Network properties.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// OS properties.
  final pulumi.Input<OsProfile?>? osProfile,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Storage properties.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARM Id of the template resource to use for deploying the vm.
  final pulumi.Input<String?>? templateId,

  /// Unique ID of the virtual machine.
  final pulumi.Input<String?>? uuid,

  /// Name of the VirtualMachine.
  final pulumi.Input<String?>? virtualMachineName,

  /// VMName is the name of VM on the SCVMM server.
  final pulumi.Input<String?>? vmName,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final pulumi.Input<String?>? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachinePropertiesAvailabilitySets>,
            List<Map<String, dynamic>>
          >(
            availabilitySets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachinePropertiesAvailabilitySets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'checkpointType': ?checkpointType,
      'checkpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Checkpoint>,
            List<Map<String, dynamic>>
          >(
            checkpoints,
            (value) =>
                pulumi.Input.encodeList<Checkpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'cloudId': ?cloudId,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'generation': ?generation,
      'guestAgentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GuestAgentProfile,
            Map<String, dynamic>
          >(guestAgentProfile, (value) => value.toMap()),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'inventoryItemId': ?inventoryItemId,
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
      'templateId': ?templateId,
      'uuid': ?uuid,
      'virtualMachineName': ?virtualMachineName,
      'vmName': ?vmName,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySets: pulumi.decodeOptionalInput(
        map['availabilitySets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePropertiesAvailabilitySets.fromMap,
        ),
      ),
      checkpointType: pulumi.decodeOptionalInput(
        map['checkpointType'],
        pulumi.decodeString,
      ),
      checkpoints: pulumi.decodeOptionalInput(
        map['checkpoints'],
        (value) => pulumi.decodeObjectList(value, Checkpoint.fromMap),
      ),
      cloudId: pulumi.decodeOptionalInput(map['cloudId'], pulumi.decodeString),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      guestAgentProfile: pulumi.decodeOptionalObjectInput(
        map['guestAgentProfile'],
        GuestAgentProfile.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        HardwareProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      virtualMachineName: pulumi.decodeOptionalInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptionalInput(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
