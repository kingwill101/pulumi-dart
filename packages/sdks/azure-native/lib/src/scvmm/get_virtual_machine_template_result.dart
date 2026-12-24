// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'network_interfaces_response.dart';
import 'system_data_response.dart';
import 'virtual_disk_response.dart';

/// Result data returned by getVirtualMachineTemplate.
class const GetVirtualMachineTemplateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets computer name.
  final String? computerName,

  /// Gets or sets the desired number of vCPUs for the vm.
  final int? cpuCount,

  /// Gets or sets the disks of the template.
  final List<VirtualDiskResponse>? disks,

  /// Gets or sets a value indicating whether to enable dynamic memory or not.
  final String? dynamicMemoryEnabled,

  /// Gets or sets the max dynamic memory for the vm.
  final int? dynamicMemoryMaxMB,

  /// Gets or sets the min dynamic memory for the vm.
  final int? dynamicMemoryMinMB,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Gets or sets the generation for the vm.
  final int? generation,

  /// Resource Id
  final String? id,

  /// Gets or sets the inventory Item ID for the resource.
  final String? inventoryItemId,

  /// Gets or sets a value indicating whether the vm template is customizable or not.
  final String? isCustomizable,

  /// Gets highly available property.
  final String? isHighlyAvailable,

  /// Gets or sets a value indicating whether to enable processor compatibility mode for live migration of VMs.
  final String? limitCpuForMigration,

  /// Gets or sets the location.
  final String? location,

  /// MemoryMB is the desired size of a virtual machine's memory, in MB.
  final int? memoryMB,

  /// Resource Name
  final String? name,

  /// Gets or sets the network interfaces of the template.
  final List<NetworkInterfacesResponse>? networkInterfaces,

  /// Gets or sets os name.
  final String? osName,

  /// Gets or sets the type of the os.
  final String? osType,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource Type
  final String? type,

  /// Unique ID of the virtual machine template.
  final String? uuid,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final String? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'computerName': ?computerName,
      'cpuCount': ?cpuCount,
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VirtualDiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dynamicMemoryEnabled': ?dynamicMemoryEnabled,
      'dynamicMemoryMaxMB': ?dynamicMemoryMaxMB,
      'dynamicMemoryMinMB': ?dynamicMemoryMinMB,
      'extendedLocation': ?extendedLocation?.toMap(),
      'generation': ?generation,
      'id': ?id,
      'inventoryItemId': ?inventoryItemId,
      'isCustomizable': ?isCustomizable,
      'isHighlyAvailable': ?isHighlyAvailable,
      'limitCpuForMigration': ?limitCpuForMigration,
      'location': ?location,
      'memoryMB': ?memoryMB,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfacesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'osName': ?osName,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptional(
        map['computerName'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptional(map['cpuCount'], pulumi.decodeInt),
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, VirtualDiskResponse.fromMap),
      ),
      dynamicMemoryEnabled: pulumi.decodeOptional(
        map['dynamicMemoryEnabled'],
        pulumi.decodeString,
      ),
      dynamicMemoryMaxMB: pulumi.decodeOptional(
        map['dynamicMemoryMaxMB'],
        pulumi.decodeInt,
      ),
      dynamicMemoryMinMB: pulumi.decodeOptional(
        map['dynamicMemoryMinMB'],
        pulumi.decodeInt,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      isCustomizable: pulumi.decodeOptional(
        map['isCustomizable'],
        pulumi.decodeString,
      ),
      isHighlyAvailable: pulumi.decodeOptional(
        map['isHighlyAvailable'],
        pulumi.decodeString,
      ),
      limitCpuForMigration: pulumi.decodeOptional(
        map['limitCpuForMigration'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memoryMB: pulumi.decodeOptional(map['memoryMB'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfacesResponse.fromMap),
      ),
      osName: pulumi.decodeOptional(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptional(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
