// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataStore.
class const GetDataStoreResult({
  /// Immutable. The content config of the data store. If this field is unset, the server behavior defaults to ContentConfig.NO_CONTENT.
  final String? contentConfig,

  /// Timestamp the DataStore was created at.
  final String? createTime,

  /// The id of the default Schema asscociated to this data store.
  final String? defaultSchemaId,

  /// The data store display name. This field must be a UTF-8 encoded string with a length limit of 128 characters. Otherwise, an INVALID_ARGUMENT error is returned.
  final String? displayName,

  /// Immutable. The industry vertical that the data store registers.
  final String? industryVertical,

  /// Immutable. The full resource name of the data store. Format: `projects/{project}/locations/{location}/collections/{collection_id}/dataStores/{data_store_id}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final String? name,

  /// The solutions that the data store enrolls. Available solutions for each industry_vertical: * `MEDIA`: `SOLUTION_TYPE_RECOMMENDATION` and `SOLUTION_TYPE_SEARCH`. * `SITE_SEARCH`: `SOLUTION_TYPE_SEARCH` is automatically enrolled. Other solutions cannot be enrolled.
  final List<String>? solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentConfig': ?contentConfig,
      'createTime': ?createTime,
      'defaultSchemaId': ?defaultSchemaId,
      'displayName': ?displayName,
      'industryVertical': ?industryVertical,
      'name': ?name,
      'solutionTypes': ?solutionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentConfig: pulumi.decodeOptional(
        map['contentConfig'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      defaultSchemaId: pulumi.decodeOptional(
        map['defaultSchemaId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      industryVertical: pulumi.decodeOptional(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      solutionTypes: pulumi.decodeOptional(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
