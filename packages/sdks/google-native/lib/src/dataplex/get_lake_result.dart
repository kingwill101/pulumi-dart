// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_status_response.dart';
import 'google_cloud_dataplex_v1_lake_metastore_response.dart';
import 'google_cloud_dataplex_v1_lake_metastore_status_response.dart';

/// Result data returned by getLake.
class const GetLakeResult({
  /// Aggregated status of the underlying assets of the lake.
  final GoogleCloudDataplexV1AssetStatusResponse? assetStatus,

  /// The time when the lake was created.
  final String? createTime,

  /// Optional. Description of the lake.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// Optional. User-defined labels for the lake.
  final Map<String, String>? labels,

  /// Optional. Settings to manage lake and Dataproc Metastore service instance association.
  final GoogleCloudDataplexV1LakeMetastoreResponse? metastore,

  /// Metastore status of the lake.
  final GoogleCloudDataplexV1LakeMetastoreStatusResponse? metastoreStatus,

  /// The relative resource name of the lake, of the form: projects/{project_number}/locations/{location_id}/lakes/{lake_id}.
  final String? name,

  /// Service account associated with this lake. This service account must be authorized to access or operate on resources managed by the lake.
  final String? serviceAccount,

  /// Current state of the lake.
  final String? state,

  /// System generated globally unique ID for the lake. This ID will be different if the lake is deleted and re-created with the same name.
  final String? uid,

  /// The time when the lake was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetStatus': ?assetStatus?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'metastore': ?metastore?.toMap(),
      'metastoreStatus': ?metastoreStatus?.toMap(),
      'name': ?name,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metastore: pulumi.decodeNullableObject(
        map['metastore'],
        GoogleCloudDataplexV1LakeMetastoreResponse.fromMap,
      ),
      metastoreStatus: pulumi.decodeNullableObject(
        map['metastoreStatus'],
        GoogleCloudDataplexV1LakeMetastoreStatusResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
