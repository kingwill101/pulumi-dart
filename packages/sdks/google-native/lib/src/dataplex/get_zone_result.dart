// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_status_response.dart';
import 'google_cloud_dataplex_v1_zone_discovery_spec_response.dart';
import 'google_cloud_dataplex_v1_zone_resource_spec_response.dart';

/// Result data returned by getZone.
class const GetZoneResult({
  /// Aggregated status of the underlying assets of the zone.
  final GoogleCloudDataplexV1AssetStatusResponse? assetStatus,

  /// The time when the zone was created.
  final String? createTime,

  /// Optional. Description of the zone.
  final String? description,

  /// Optional. Specification of the discovery feature applied to data in this zone.
  final GoogleCloudDataplexV1ZoneDiscoverySpecResponse? discoverySpec,

  /// Optional. User friendly display name.
  final String? displayName,

  /// Optional. User defined labels for the zone.
  final Map<String, String>? labels,

  /// The relative resource name of the zone, of the form: projects/{project_number}/locations/{location_id}/lakes/{lake_id}/zones/{zone_id}.
  final String? name,

  /// Specification of the resources that are referenced by the assets within this zone.
  final GoogleCloudDataplexV1ZoneResourceSpecResponse? resourceSpec,

  /// Current state of the zone.
  final String? state,

  /// Immutable. The type of the zone.
  final String? type,

  /// System generated globally unique ID for the zone. This ID will be different if the zone is deleted and re-created with the same name.
  final String? uid,

  /// The time when the zone was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetStatus': ?assetStatus?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'discoverySpec': ?discoverySpec?.toMap(),
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'resourceSpec': ?resourceSpec?.toMap(),
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetStatus: pulumi.decodeNullableObject(
        map['assetStatus'],
        GoogleCloudDataplexV1AssetStatusResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      discoverySpec: pulumi.decodeNullableObject(
        map['discoverySpec'],
        GoogleCloudDataplexV1ZoneDiscoverySpecResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceSpec: pulumi.decodeNullableObject(
        map['resourceSpec'],
        GoogleCloudDataplexV1ZoneResourceSpecResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
