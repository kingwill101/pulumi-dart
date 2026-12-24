// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_access_spec_response.dart';
import 'google_cloud_dataplex_v1_resource_access_spec_response.dart';

/// Result data returned by getAttribute.
class const GetAttributeResult({
  /// The number of child attributes present for this attribute.
  final int? attributeCount,

  /// The time when the DataAttribute was created.
  final String? createTime,

  /// Optional. Specified when applied to data stored on the resource (eg: rows, columns in BigQuery Tables).
  final GoogleCloudDataplexV1DataAccessSpecResponse? dataAccessSpec,

  /// Optional. Description of the DataAttribute.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. User-defined labels for the DataAttribute.
  final Map<String, String>? labels,

  /// The relative resource name of the dataAttribute, of the form: projects/{project_number}/locations/{location_id}/dataTaxonomies/{dataTaxonomy}/attributes/{data_attribute_id}.
  final String? name,

  /// Optional. The ID of the parent DataAttribute resource, should belong to the same data taxonomy. Circular dependency in parent chain is not valid. Maximum depth of the hierarchy allowed is 4. a -&gt; b -&gt; c -&gt; d -&gt; e, depth = 4
  final String? parentId,

  /// Optional. Specified when applied to a resource (eg: Cloud Storage bucket, BigQuery dataset, BigQuery table).
  final GoogleCloudDataplexV1ResourceAccessSpecResponse? resourceAccessSpec,

  /// System generated globally unique ID for the DataAttribute. This ID will be different if the DataAttribute is deleted and re-created with the same name.
  final String? uid,

  /// The time when the DataAttribute was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeCount': ?attributeCount,
      'createTime': ?createTime,
      'dataAccessSpec': ?dataAccessSpec?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'parentId': ?parentId,
      'resourceAccessSpec': ?resourceAccessSpec?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeCount: pulumi.decodeOptional(
        map['attributeCount'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataAccessSpec: pulumi.decodeNullableObject(
        map['dataAccessSpec'],
        GoogleCloudDataplexV1DataAccessSpecResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
      resourceAccessSpec: pulumi.decodeNullableObject(
        map['resourceAccessSpec'],
        GoogleCloudDataplexV1ResourceAccessSpecResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
