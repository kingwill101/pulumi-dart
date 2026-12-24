// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'network_interface_response.dart';
import 'resource_status_response.dart';
import 'system_data_response.dart';
import 'virtual_disk_response.dart';

/// Result data returned by getVirtualMachineTemplate.
class const GetVirtualMachineTemplateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// Gets or sets the disks the template.
  final List<VirtualDiskResponse>? disks,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Firmware type
  final String? firmwareType,

  /// Gets or sets the folder path of the template.
  final String? folderPath,

  /// Gets or sets the Id.
  final String? id,

  /// Gets or sets the inventory Item ID for the virtual machine template.
  final String? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Gets or sets the location.
  final String? location,

  /// Gets or sets memory size in MBs for the template.
  final int? memorySizeMB,

  /// Gets or sets the vCenter Managed Object name for the virtual machine template.
  final String? moName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the virtual machine
  /// template.
  final String? moRefId,

  /// Gets or sets the name.
  final String? name,

  /// Gets or sets the network interfaces of the template.
  final List<NetworkInterfaceResponse>? networkInterfaces,

  /// Gets or sets the number of vCPUs for the template.
  final int? numCPUs,

  /// Gets or sets the number of cores per socket for the template.
  /// Defaults to 1 if unspecified.
  final int? numCoresPerSocket,

  /// Gets or sets os name.
  final String? osName,

  /// Gets or sets the type of the os.
  final String? osType,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// The resource status information.
  final List<ResourceStatusResponse>? statuses,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Gets or sets the Resource tags.
  final Map<String, String>? tags,

  /// Gets or sets the current version of VMware Tools.
  final String? toolsVersion,

  /// Gets or sets the current version status of VMware Tools installed in the guest operating system.
  final String? toolsVersionStatus,

  /// Gets or sets the type of the resource.
  final String? type,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,

  /// Gets or sets the ARM Id of the vCenter resource in which this template resides.
  final String? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customResourceName': ?customResourceName,
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VirtualDiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'firmwareType': ?firmwareType,
      'folderPath': ?folderPath,
      'id': ?id,
      'inventoryItemId': ?inventoryItemId,
      'kind': ?kind,
      'location': ?location,
      'memorySizeMB': ?memorySizeMB,
      'moName': ?moName,
      'moRefId': ?moRefId,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'numCPUs': ?numCPUs,
      'numCoresPerSocket': ?numCoresPerSocket,
      'osName': ?osName,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'toolsVersion': ?toolsVersion,
      'toolsVersionStatus': ?toolsVersionStatus,
      'type': ?type,
      'uuid': ?uuid,
      'vCenterId': ?vCenterId,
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
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, VirtualDiskResponse.fromMap),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memorySizeMB: pulumi.decodeOptional(
        map['memorySizeMB'],
        pulumi.decodeInt,
      ),
      moName: pulumi.decodeOptional(map['moName'], pulumi.decodeString),
      moRefId: pulumi.decodeOptional(map['moRefId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      numCPUs: pulumi.decodeOptional(map['numCPUs'], pulumi.decodeInt),
      numCoresPerSocket: pulumi.decodeOptional(
        map['numCoresPerSocket'],
        pulumi.decodeInt,
      ),
      osName: pulumi.decodeOptional(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceStatusResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      toolsVersion: pulumi.decodeOptional(
        map['toolsVersion'],
        pulumi.decodeString,
      ),
      toolsVersionStatus: pulumi.decodeOptional(
        map['toolsVersionStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vCenterId: pulumi.decodeOptional(map['vCenterId'], pulumi.decodeString),
    );
  }
}
