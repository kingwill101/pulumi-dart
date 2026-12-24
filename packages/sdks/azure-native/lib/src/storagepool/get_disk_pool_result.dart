// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';
import 'system_metadata_response.dart';

/// Result data returned by getDiskPool.
class const GetDiskPoolResult({
  /// List of additional capabilities for Disk Pool.
  final List<String>? additionalCapabilities,

  /// Logical zone for Disk Pool resource; example: ["1"].
  final List<String>? availabilityZones,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of Azure Managed Disks to attach to a Disk Pool.
  final List<DiskResponse>? disks,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives.
  final String? location,

  /// Azure resource id. Indicates if this resource is managed by another Azure resource.
  final String? managedBy,

  /// List of Azure resource ids that manage this resource.
  final List<String>? managedByExtended,

  /// The name of the resource
  final String? name,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// Operational status of the Disk Pool.
  final String? status,

  /// Azure Resource ID of a Subnet for the Disk Pool.
  final String? subnetId,

  /// Resource metadata required by ARM RPC
  final SystemMetadataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Sku tier
  final String? tier,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities': ?additionalCapabilities,
      'availabilityZones': ?availabilityZones,
      'azureApiVersion': ?azureApiVersion,
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedByExtended': ?managedByExtended,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'subnetId': ?subnetId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tier': ?tier,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptional(
        map['additionalCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managedByExtended: pulumi.decodeOptional(
        map['managedByExtended'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemMetadataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
