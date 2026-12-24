// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'guest_agent_profile_response.dart';
import 'hardware_profile_response.dart';
import 'identity_response.dart';
import 'network_profile_response.dart';
import 'os_profile_response.dart';
import 'placement_profile_response.dart';
import 'resource_status_response.dart';
import 'security_profile_response.dart';
import 'storage_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVirtualMachine.
class const GetVirtualMachineResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Firmware type
  final String? firmwareType,

  /// Gets or sets the folder path of the vm.
  final String? folderPath,

  /// Guest agent status properties.
  final GuestAgentProfileResponse? guestAgentProfile,

  /// Hardware properties.
  final HardwareProfileResponse? hardwareProfile,

  /// Gets or sets the Id.
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// Gets or sets the instance uuid of the vm.
  final String? instanceUuid,

  /// Gets or sets the inventory Item ID for the virtual machine.
  final String? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Gets or sets the location.
  final String? location,

  /// Gets or sets the vCenter Managed Object name for the virtual machine.
  final String? moName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the virtual machine.
  final String? moRefId,

  /// Gets or sets the name.
  final String? name,

  /// Network properties.
  final NetworkProfileResponse? networkProfile,

  /// OS properties.
  final OsProfileResponse? osProfile,

  /// Placement properties.
  final PlacementProfileResponse? placementProfile,

  /// Gets the power state of the virtual machine.
  final String? powerState,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// Gets or sets the ARM Id of the resourcePool resource on which this virtual machine will
  /// deploy.
  final String? resourcePoolId,

  /// Gets the security profile.
  final SecurityProfileResponse? securityProfile,

  /// Gets or sets the SMBIOS UUID of the vm.
  final String? smbiosUuid,

  /// The resource status information.
  final List<ResourceStatusResponse>? statuses,

  /// Storage properties.
  final StorageProfileResponse? storageProfile,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Gets or sets the Resource tags.
  final Map<String, String>? tags,

  /// Gets or sets the ARM Id of the template resource to deploy the virtual machine.
  final String? templateId,

  /// Gets or sets the type of the resource.
  final String? type,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,

  /// Gets or sets the ARM Id of the vCenter resource in which this resource pool resides.
  final String? vCenterId,

  /// Gets or sets a unique identifier for the vm resource.
  final String? vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customResourceName': ?customResourceName,
      'extendedLocation': ?extendedLocation?.toMap(),
      'firmwareType': ?firmwareType,
      'folderPath': ?folderPath,
      'guestAgentProfile': ?guestAgentProfile?.toMap(),
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'instanceUuid': ?instanceUuid,
      'inventoryItemId': ?inventoryItemId,
      'kind': ?kind,
      'location': ?location,
      'moName': ?moName,
      'moRefId': ?moRefId,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'placementProfile': ?placementProfile?.toMap(),
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'resourcePoolId': ?resourcePoolId,
      'securityProfile': ?securityProfile?.toMap(),
      'smbiosUuid': ?smbiosUuid,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'templateId': ?templateId,
      'type': ?type,
      'uuid': ?uuid,
      'vCenterId': ?vCenterId,
      'vmId': ?vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customResourceName: pulumi.decodeOptional(
        map['customResourceName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      firmwareType: pulumi.decodeOptional(
        map['firmwareType'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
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
      instanceUuid: pulumi.decodeOptional(
        map['instanceUuid'],
        pulumi.decodeString,
      ),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      moName: pulumi.decodeOptional(map['moName'], pulumi.decodeString),
      moRefId: pulumi.decodeOptional(map['moRefId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OsProfileResponse.fromMap,
      ),
      placementProfile: pulumi.decodeNullableObject(
        map['placementProfile'],
        PlacementProfileResponse.fromMap,
      ),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourcePoolId: pulumi.decodeOptional(
        map['resourcePoolId'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      smbiosUuid: pulumi.decodeOptional(map['smbiosUuid'], pulumi.decodeString),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceStatusResponse.fromMap),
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
      vCenterId: pulumi.decodeOptional(map['vCenterId'], pulumi.decodeString),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
    );
  }
}
