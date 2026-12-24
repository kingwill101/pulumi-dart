// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getReplication.
class GetReplicationResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The resource ID.
  final String? id;

  /// The location of the resource. This cannot be changed after the resource is created.
  final String? location;

  /// The name of the resource.
  final String? name;

  /// The provisioning state of the replication at the time the operation was called.
  final String? provisioningState;

  /// Specifies whether the replication's regional endpoint is enabled. Requests will not be routed to a replication whose regional endpoint is disabled, however its data will continue to be synced with other replications.
  final bool? regionEndpointEnabled;

  /// The status of the replication at the time the operation was called.
  final StatusResponse? status;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// The tags of the resource.
  final Map<String, String>? tags;

  /// The type of the resource.
  final String? type;

  /// Whether or not zone redundancy is enabled for this container registry replication
  final String? zoneRedundancy;

  /// Creates a new [GetReplicationResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [id] The resource ID.
  /// [location] The location of the resource. This cannot be changed after the resource is created.
  /// [name] The name of the resource.
  /// [provisioningState] The provisioning state of the replication at the time the operation was called.
  /// [regionEndpointEnabled] Specifies whether the replication's regional endpoint is enabled. Requests will not be routed to a replication whose regional endpoint is disabled, however its data will continue to be synced with other replications.
  /// [status] The status of the replication at the time the operation was called.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] The tags of the resource.
  /// [type] The type of the resource.
  /// [zoneRedundancy] Whether or not zone redundancy is enabled for this container registry replication
  new({
    this.azureApiVersion,
    this.id,
    this.location,
    this.name,
    this.provisioningState,
    bool? regionEndpointEnabled,
    this.status,
    this.systemData,
    this.tags,
    this.type,
    String? zoneRedundancy,
  }) : regionEndpointEnabled = regionEndpointEnabled ?? true,
       zoneRedundancy = zoneRedundancy ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'regionEndpointEnabled': ?regionEndpointEnabled,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zoneRedundancy': ?zoneRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionEndpointEnabled: pulumi.decodeOptional(
        map['regionEndpointEnabled'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponse.fromMap,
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
      zoneRedundancy: pulumi.decodeOptional(
        map['zoneRedundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
