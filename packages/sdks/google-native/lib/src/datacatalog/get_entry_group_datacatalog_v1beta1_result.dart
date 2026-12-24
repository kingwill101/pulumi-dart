// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1beta1_system_timestamps_response.dart';

/// Result data returned by getEntryGroup.
class const GetEntryGroupDatacatalogV1beta1Result({
  /// Timestamps about this EntryGroup. Default value is empty timestamps.
  final GoogleCloudDatacatalogV1beta1SystemTimestampsResponse?
  dataCatalogTimestamps,

  /// Entry group description, which can consist of several sentences or paragraphs that describe entry group contents. Default value is an empty string.
  final String? description,

  /// A short name to identify the entry group, for example, "analytics data - jan 2011". Default value is an empty string.
  final String? displayName,

  /// The resource name of the entry group in URL format. Example: * projects/{project_id}/locations/{location}/entryGroups/{entry_group_id} Note that this EntryGroup and its child resources may not actually be stored in the location in this name.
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
        GoogleCloudDatacatalogV1beta1SystemTimestampsResponse.fromMap,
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
