// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'hardware_profile_response.dart';
import 'infrastructure_profile_response.dart';
import 'network_profile_response.dart';
import 'os_profile_for_vminstance_response.dart';
import 'storage_profile_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_instance_properties_response_availability_sets.dart';

/// Result data returned by getVirtualMachineInstance.
class const GetVirtualMachineInstanceResult({
  /// Availability Sets in vm.
  final List<VirtualMachineInstancePropertiesResponseAvailabilitySets>?
  availabilitySets,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Hardware properties.
  final HardwareProfileResponse? hardwareProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Gets the infrastructure profile.
  final InfrastructureProfileResponse? infrastructureProfile,

  /// The name of the resource
  final String? name,

  /// Network properties.
  final NetworkProfileResponse? networkProfile,

  /// OS properties.
  final OsProfileForVMInstanceResponse? osProfile,

  /// Gets the power state of the virtual machine.
  final String? powerState,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// Storage properties.
  final StorageProfileResponse? storageProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySets': ?switch (availabilitySets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualMachineInstancePropertiesResponseAvailabilitySets,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'id': ?id,
      'infrastructureProfile': ?infrastructureProfile?.toMap(),
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySets: pulumi.decodeOptional(
        map['availabilitySets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineInstancePropertiesResponseAvailabilitySets.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeNullableObject(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      infrastructureProfile: pulumi.decodeNullableObject(
        map['infrastructureProfile'],
        InfrastructureProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OsProfileForVMInstanceResponse.fromMap,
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
