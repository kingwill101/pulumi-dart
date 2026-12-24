// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_lineage_v1_origin_response.dart';

/// Result data returned by getProcess.
class const GetProcessResult({
  /// Optional. The attributes of the process. Should only be used for the purpose of non-semantic management (classifying, describing or labeling the process). Up to 100 attributes are allowed.
  final Map<String, String>? attributes,

  /// Optional. A human-readable name you can set to display in a user interface. Must be not longer than 200 characters and only contain UTF-8 letters or numbers, spaces or characters like `_-:&.`
  final String? displayName,

  /// Immutable. The resource name of the lineage process. Format: `projects/{project}/locations/{location}/processes/{process}`. Can be specified or auto-assigned. {process} must be not longer than 200 characters and only contain characters in a set: `a-zA-Z0-9_-:.`
  final String? name,

  /// Optional. The origin of this process and its runs and lineage events.
  final GoogleCloudDatacatalogLineageV1OriginResponse? origin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'displayName': ?displayName,
      'name': ?name,
      'origin': ?origin?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      origin: pulumi.decodeNullableObject(
        map['origin'],
        GoogleCloudDatacatalogLineageV1OriginResponse.fromMap,
      ),
    );
  }
}
