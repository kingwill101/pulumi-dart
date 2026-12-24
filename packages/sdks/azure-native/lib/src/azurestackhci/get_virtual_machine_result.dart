// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'guest_agent_profile_response.dart';
import 'identity_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_properties_response_hardware_profile.dart';
import 'virtual_machine_properties_response_network_profile.dart';
import 'virtual_machine_properties_response_os_profile.dart';
import 'virtual_machine_properties_response_security_profile.dart';
import 'virtual_machine_properties_response_storage_profile.dart';
import 'virtual_machine_status_response.dart';

/// Result data returned by getVirtualMachine.
class const GetVirtualMachineResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Guest agent status properties.
  final GuestAgentProfileResponse? guestAgentProfile,

  /// HardwareProfile - Specifies the hardware settings for the virtual machine.
  final VirtualMachinePropertiesResponseHardwareProfile? hardwareProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Identity for the resource.
  final IdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// NetworkProfile - describes the network configuration the virtual machine
  final VirtualMachinePropertiesResponseNetworkProfile? networkProfile,

  /// OsProfile - describes the configuration of the operating system and sets login data
  final VirtualMachinePropertiesResponseOsProfile? osProfile,

  /// Provisioning state of the virtual machine.
  final String? provisioningState,

  /// SecurityProfile - Specifies the security settings for the virtual machine.
  final VirtualMachinePropertiesResponseSecurityProfile? securityProfile,

  /// The observed state of virtual machines
  final VirtualMachineStatusResponse? status,

  /// StorageProfile - contains information about the disks and storage information for the virtual machine
  final VirtualMachinePropertiesResponseStorageProfile? storageProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Unique identifier for the vm resource.
  final String? vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'guestAgentProfile': ?guestAgentProfile?.toMap(),
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'provisioningState': ?provisioningState,
      'securityProfile': ?securityProfile?.toMap(),
      'status': ?status?.toMap(),
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmId': ?vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      guestAgentProfile: pulumi.decodeNullableObject(
        map['guestAgentProfile'],
        GuestAgentProfileResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeNullableObject(
        map['hardwareProfile'],
        VirtualMachinePropertiesResponseHardwareProfile.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        VirtualMachinePropertiesResponseNetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        VirtualMachinePropertiesResponseOsProfile.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        VirtualMachinePropertiesResponseSecurityProfile.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        VirtualMachineStatusResponse.fromMap,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        VirtualMachinePropertiesResponseStorageProfile.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
    );
  }
}
