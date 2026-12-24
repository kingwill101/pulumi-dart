// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'guest_agent_profile.dart';
import 'hardware_profile.dart';
import 'identity.dart';
import 'network_profile.dart';
import 'os_profile.dart';
import 'placement_profile.dart';
import 'security_profile.dart';
import 'storage_profile.dart';

/// {@template pulumi_connectedvmwarevsphere_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// Gets or sets the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Firmware type
  final pulumi.Input<dynamic>? firmwareType,

  /// Guest agent status properties.
  final pulumi.Input<GuestAgentProfile?>? guestAgentProfile,

  /// Hardware properties.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// Gets or sets the inventory Item ID for the virtual machine.
  final pulumi.Input<String?>? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the virtual machine.
  final pulumi.Input<String?>? moRefId,

  /// Network properties.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// OS properties.
  final pulumi.Input<OsProfile?>? osProfile,

  /// Placement properties.
  final pulumi.Input<PlacementProfile?>? placementProfile,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the ARM Id of the resourcePool resource on which this virtual machine will
  /// deploy.
  final pulumi.Input<String?>? resourcePoolId,

  /// Gets the security profile.
  final pulumi.Input<SecurityProfile?>? securityProfile,

  /// Gets or sets the SMBIOS UUID of the vm.
  final pulumi.Input<String?>? smbiosUuid,

  /// Storage properties.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the ARM Id of the template resource to deploy the virtual machine.
  final pulumi.Input<String?>? templateId,

  /// Gets or sets the ARM Id of the vCenter resource in which this resource pool resides.
  final pulumi.Input<String?>? vCenterId,

  /// Name of the virtual machine resource.
  final pulumi.Input<String?>? virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'firmwareType': ?firmwareType,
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
      'kind': ?kind,
      'location': ?location,
      'moRefId': ?moRefId,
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
      'placementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementProfile,
            Map<String, dynamic>
          >(placementProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourcePoolId': ?resourcePoolId,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'smbiosUuid': ?smbiosUuid,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
      'templateId': ?templateId,
      'vCenterId': ?vCenterId,
      'virtualMachineName': ?virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      firmwareType: pulumi.decodeOptionalInput(
        map['firmwareType'],
        (value) => value,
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
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      moRefId: pulumi.decodeOptionalInput(map['moRefId'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfile.fromMap,
      ),
      placementProfile: pulumi.decodeOptionalObjectInput(
        map['placementProfile'],
        PlacementProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcePoolId: pulumi.decodeOptionalInput(
        map['resourcePoolId'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      smbiosUuid: pulumi.decodeOptionalInput(
        map['smbiosUuid'],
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
      vCenterId: pulumi.decodeOptionalInput(
        map['vCenterId'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeOptionalInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
