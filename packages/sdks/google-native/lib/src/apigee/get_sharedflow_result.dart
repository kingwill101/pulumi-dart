// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_entity_metadata_response.dart';

/// Result data returned by getSharedflow.
class const GetSharedflowResult({
  /// The id of the most recently created revision for this shared flow.
  final String? latestRevisionId,

  /// Metadata describing the shared flow.
  final GoogleCloudApigeeV1EntityMetadataResponse? metaData,

  /// The ID of the shared flow.
  final String? name,

  /// A list of revisions of this shared flow.
  final List<String>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestRevisionId': ?latestRevisionId,
      'metaData': ?metaData?.toMap(),
      'name': ?name,
      'revision': ?revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestRevisionId: pulumi.decodeOptional(
        map['latestRevisionId'],
        pulumi.decodeString,
      ),
      metaData: pulumi.decodeNullableObject(
        map['metaData'],
        GoogleCloudApigeeV1EntityMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      revision: pulumi.decodeOptional(
        map['revision'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
