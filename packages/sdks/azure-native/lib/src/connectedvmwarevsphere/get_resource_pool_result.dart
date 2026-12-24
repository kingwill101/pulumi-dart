// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'resource_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getResourcePool.
class const GetResourcePoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the max CPU usage across all cores on the pool in MHz.
  final double? cpuCapacityMHz,

  /// Gets or sets CPULimitMHz which specifies a CPU usage limit in MHz.
  /// Utilization will not exceed this limit even if there are available resources.
  final double? cpuLimitMHz,

  /// Gets the used CPU usage across all cores on the pool in MHz.
  final double? cpuOverallUsageMHz,

  /// Gets or sets CPUReservationMHz which specifies the CPU size in MHz that is guaranteed
  /// to be available.
  final double? cpuReservationMHz,

  /// Gets or sets CPUSharesLevel which specifies the CPU allocation level for this pool.
  /// This property is used in relative allocation between resource consumers.
  final String? cpuSharesLevel,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// Gets the datastore ARM ids.
  final List<String>? datastoreIds,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Gets or sets the Id.
  final String? id,

  /// Gets or sets the inventory Item ID for the resource pool.
  final String? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Gets or sets the location.
  final String? location,

  /// Gets the total amount of physical memory on the pool in GB.
  final double? memCapacityGB,

  /// Gets or sets MemLimitMB specifies a memory usage limit in megabytes.
  /// Utilization will not exceed the specified limit even if there are available resources.
  final double? memLimitMB,

  /// Gets the used physical memory on the pool in GB.
  final double? memOverallUsageGB,

  /// Gets or sets MemReservationMB which specifies the guaranteed available memory in
  /// megabytes.
  final double? memReservationMB,

  /// Gets or sets CPUSharesLevel which specifies the memory allocation level for this pool.
  /// This property is used in relative allocation between resource consumers.
  final String? memSharesLevel,

  /// Gets or sets the vCenter Managed Object name for the resource pool.
  final String? moName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the resource pool.
  final String? moRefId,

  /// Gets or sets the name.
  final String? name,

  /// Gets the network ARM ids.
  final List<String>? networkIds,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// The resource status information.
  final List<ResourceStatusResponse>? statuses,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Gets or sets the Resource tags.
  final Map<String, String>? tags,

  /// Gets or sets the type of the resource.
  final String? type,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,

  /// Gets or sets the ARM Id of the vCenter resource in which this resource pool resides.
  final String? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cpuCapacityMHz': ?cpuCapacityMHz,
      'cpuLimitMHz': ?cpuLimitMHz,
      'cpuOverallUsageMHz': ?cpuOverallUsageMHz,
      'cpuReservationMHz': ?cpuReservationMHz,
      'cpuSharesLevel': ?cpuSharesLevel,
      'customResourceName': ?customResourceName,
      'datastoreIds': ?datastoreIds,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'inventoryItemId': ?inventoryItemId,
      'kind': ?kind,
      'location': ?location,
      'memCapacityGB': ?memCapacityGB,
      'memLimitMB': ?memLimitMB,
      'memOverallUsageGB': ?memOverallUsageGB,
      'memReservationMB': ?memReservationMB,
      'memSharesLevel': ?memSharesLevel,
      'moName': ?moName,
      'moRefId': ?moRefId,
      'name': ?name,
      'networkIds': ?networkIds,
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
      cpuCapacityMHz: pulumi.decodeOptional(
        map['cpuCapacityMHz'],
        pulumi.decodeNumber,
      ),
      cpuLimitMHz: pulumi.decodeOptional(
        map['cpuLimitMHz'],
        pulumi.decodeNumber,
      ),
      cpuOverallUsageMHz: pulumi.decodeOptional(
        map['cpuOverallUsageMHz'],
        pulumi.decodeNumber,
      ),
      cpuReservationMHz: pulumi.decodeOptional(
        map['cpuReservationMHz'],
        pulumi.decodeNumber,
      ),
      cpuSharesLevel: pulumi.decodeOptional(
        map['cpuSharesLevel'],
        pulumi.decodeString,
      ),
      customResourceName: pulumi.decodeOptional(
        map['customResourceName'],
        pulumi.decodeString,
      ),
      datastoreIds: pulumi.decodeOptional(
        map['datastoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memCapacityGB: pulumi.decodeOptional(
        map['memCapacityGB'],
        pulumi.decodeNumber,
      ),
      memLimitMB: pulumi.decodeOptional(map['memLimitMB'], pulumi.decodeNumber),
      memOverallUsageGB: pulumi.decodeOptional(
        map['memOverallUsageGB'],
        pulumi.decodeNumber,
      ),
      memReservationMB: pulumi.decodeOptional(
        map['memReservationMB'],
        pulumi.decodeNumber,
      ),
      memSharesLevel: pulumi.decodeOptional(
        map['memSharesLevel'],
        pulumi.decodeString,
      ),
      moName: pulumi.decodeOptional(map['moName'], pulumi.decodeString),
      moRefId: pulumi.decodeOptional(map['moRefId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkIds: pulumi.decodeOptional(
        map['networkIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vCenterId: pulumi.decodeOptional(map['vCenterId'], pulumi.decodeString),
    );
  }
}
