// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_discovery_spec_response.dart';
import 'google_cloud_dataplex_v1_asset_discovery_status_response.dart';
import 'google_cloud_dataplex_v1_asset_resource_spec_response.dart';
import 'google_cloud_dataplex_v1_asset_resource_status_response.dart';
import 'google_cloud_dataplex_v1_asset_security_status_response.dart';

/// Result data returned by getAsset.
class const GetAssetResult({
  /// The time when the asset was created.
  final String? createTime,

  /// Optional. Description of the asset.
  final String? description,

  /// Optional. Specification of the discovery feature applied to data referenced by this asset. When this spec is left unset, the asset will use the spec set on the parent zone.
  final GoogleCloudDataplexV1AssetDiscoverySpecResponse? discoverySpec,

  /// Status of the discovery feature applied to data referenced by this asset.
  final GoogleCloudDataplexV1AssetDiscoveryStatusResponse? discoveryStatus,

  /// Optional. User friendly display name.
  final String? displayName,

  /// Optional. User defined labels for the asset.
  final Map<String, String>? labels,

  /// The relative resource name of the asset, of the form: projects/{project_number}/locations/{location_id}/lakes/{lake_id}/zones/{zone_id}/assets/{asset_id}.
  final String? name,

  /// Specification of the resource that is referenced by this asset.
  final GoogleCloudDataplexV1AssetResourceSpecResponse? resourceSpec,

  /// Status of the resource referenced by this asset.
  final GoogleCloudDataplexV1AssetResourceStatusResponse? resourceStatus,

  /// Status of the security policy applied to resource referenced by this asset.
  final GoogleCloudDataplexV1AssetSecurityStatusResponse? securityStatus,

  /// Current state of the asset.
  final String? state,

  /// System generated globally unique ID for the asset. This ID will be different if the asset is deleted and re-created with the same name.
  final String? uid,

  /// The time when the asset was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'discoverySpec': ?discoverySpec?.toMap(),
      'discoveryStatus': ?discoveryStatus?.toMap(),
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'resourceSpec': ?resourceSpec?.toMap(),
      'resourceStatus': ?resourceStatus?.toMap(),
      'securityStatus': ?securityStatus?.toMap(),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      discoverySpec: pulumi.decodeNullableObject(
        map['discoverySpec'],
        GoogleCloudDataplexV1AssetDiscoverySpecResponse.fromMap,
      ),
      discoveryStatus: pulumi.decodeNullableObject(
        map['discoveryStatus'],
        GoogleCloudDataplexV1AssetDiscoveryStatusResponse.fromMap,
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
        GoogleCloudDataplexV1AssetResourceSpecResponse.fromMap,
      ),
      resourceStatus: pulumi.decodeNullableObject(
        map['resourceStatus'],
        GoogleCloudDataplexV1AssetResourceStatusResponse.fromMap,
      ),
      securityStatus: pulumi.decodeNullableObject(
        map['securityStatus'],
        GoogleCloudDataplexV1AssetSecurityStatusResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
