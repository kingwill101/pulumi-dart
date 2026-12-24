// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'checkpoint_response.dart';
import 'extended_location_response.dart';
import 'guest_agent_profile_response.dart';
import 'hardware_profile_response.dart';
import 'identity_response.dart';
import 'network_profile_response.dart';
import 'os_profile_response.dart';
import 'storage_profile_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_properties_response_availability_sets.dart';

/// Result data returned by getVirtualMachine.
class const GetVirtualMachineResult({
  /// Availability Sets in vm.
  final List<VirtualMachinePropertiesResponseAvailabilitySets>?
  availabilitySets,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of checkpoint supported for the vm.
  final String? checkpointType,

  /// Checkpoints in the vm.
  final List<CheckpointResponse>? checkpoints,

  /// ARM Id of the cloud resource to use for deploying the vm.
  final String? cloudId,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Gets or sets the generation for the vm.
  final int? generation,

  /// Guest agent status properties.
  final GuestAgentProfileResponse? guestAgentProfile,

  /// Hardware properties.
  final HardwareProfileResponse? hardwareProfile,

  /// Resource Id
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// Gets or sets the inventory Item ID for the resource.
  final String? inventoryItemId,

  /// Last restored checkpoint in the vm.
  final CheckpointResponse? lastRestoredVMCheckpoint,

  /// Gets or sets the location.
  final String? location,

  /// Resource Name
  final String? name,

  /// Network properties.
  final NetworkProfileResponse? networkProfile,

  /// OS properties.
  final OsProfileResponse? osProfile,

  /// Gets the power state of the virtual machine.
  final String? powerState,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// Storage properties.
  final StorageProfileResponse? storageProfile,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// ARM Id of the template resource to use for deploying the vm.
  final String? templateId,

  /// Resource Type
  final String? type,

  /// Unique ID of the virtual machine.
  final String? uuid,

  /// VMName is the name of VM on the SCVMM server.
  final String? vmName,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final String? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySets': ?switch (availabilitySets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualMachinePropertiesResponseAvailabilitySets,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'checkpointType': ?checkpointType,
      'checkpoints': ?switch (checkpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CheckpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cloudId': ?cloudId,
      'extendedLocation': ?extendedLocation?.toMap(),
      'generation': ?generation,
      'guestAgentProfile': ?guestAgentProfile?.toMap(),
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'inventoryItemId': ?inventoryItemId,
      'lastRestoredVMCheckpoint': ?lastRestoredVMCheckpoint?.toMap(),
      'location': ?location,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'templateId': ?templateId,
      'type': ?type,
      'uuid': ?uuid,
      'vmName': ?vmName,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySets: pulumi.decodeOptional(
        map['availabilitySets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePropertiesResponseAvailabilitySets.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      checkpointType: pulumi.decodeOptional(
        map['checkpointType'],
        pulumi.decodeString,
      ),
      checkpoints: pulumi.decodeOptional(
        map['checkpoints'],
        (value) => pulumi.decodeObjectList(value, CheckpointResponse.fromMap),
      ),
      cloudId: pulumi.decodeOptional(map['cloudId'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeInt),
      guestAgentProfile: pulumi.decodeNullableObject(
        map['guestAgentProfile'],
        GuestAgentProfileResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeNullableObject(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      lastRestoredVMCheckpoint: pulumi.decodeNullableObject(
        map['lastRestoredVMCheckpoint'],
        CheckpointResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OsProfileResponse.fromMap,
      ),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vmName: pulumi.decodeOptional(map['vmName'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptional(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
