// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'resource_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// Gets the datastore ARM ids.
  final List<String>? datastoreIds,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Gets or sets the Id.
  final String? id,

  /// Gets or sets the inventory Item ID for the cluster.
  final String? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Gets or sets the location.
  final String? location,

  /// Gets or sets the vCenter Managed Object name for the cluster.
  final String? moName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the cluster.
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

  /// Gets the max CPU usage across all cores on the cluster in MHz.
  final double? totalCpuMHz,

  /// Gets the total amount of physical memory on the cluster in GB.
  final double? totalMemoryGB,

  /// Gets or sets the type of the resource.
  final String? type,

  /// Gets the used CPU usage across all cores on the cluster in MHz.
  final double? usedCpuMHz,

  /// Gets the used physical memory on the cluster in GB.
  final double? usedMemoryGB,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,

  /// Gets or sets the ARM Id of the vCenter resource in which this cluster resides.
  final String? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customResourceName': ?customResourceName,
      'datastoreIds': ?datastoreIds,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'inventoryItemId': ?inventoryItemId,
      'kind': ?kind,
      'location': ?location,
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
      'totalCpuMHz': ?totalCpuMHz,
      'totalMemoryGB': ?totalMemoryGB,
      'type': ?type,
      'usedCpuMHz': ?usedCpuMHz,
      'usedMemoryGB': ?usedMemoryGB,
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
      totalCpuMHz: pulumi.decodeOptional(
        map['totalCpuMHz'],
        pulumi.decodeNumber,
      ),
      totalMemoryGB: pulumi.decodeOptional(
        map['totalMemoryGB'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usedCpuMHz: pulumi.decodeOptional(map['usedCpuMHz'], pulumi.decodeNumber),
      usedMemoryGB: pulumi.decodeOptional(
        map['usedMemoryGB'],
        pulumi.decodeNumber,
      ),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vCenterId: pulumi.decodeOptional(map['vCenterId'], pulumi.decodeString),
    );
  }
}
