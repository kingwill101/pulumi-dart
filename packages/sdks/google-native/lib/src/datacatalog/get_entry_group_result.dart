// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_system_timestamps_response.dart';

/// Result data returned by getEntryGroup.
class const GetEntryGroupResult({
  /// Timestamps of the entry group. Default value is empty.
  final GoogleCloudDatacatalogV1SystemTimestampsResponse? dataCatalogTimestamps,

  /// Entry group description. Can consist of several sentences or paragraphs that describe the entry group contents. Default value is an empty string.
  final String? description,

  /// A short name to identify the entry group, for example, "analytics data - jan 2011". Default value is an empty string.
  final String? displayName,

  /// The resource name of the entry group in URL format. Note: The entry group itself and its child resources might not be stored in the location specified in its name.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogTimestamps': ?dataCatalogTimestamps?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogTimestamps: pulumi.decodeNullableObject(
        map['dataCatalogTimestamps'],
        GoogleCloudDatacatalogV1SystemTimestampsResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
