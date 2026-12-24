// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataStoresDataStore({
  /// The content configuration of the data store (e.g. `NO_CONTENT`, `CONTENT_REQUIRED`, `PUBLIC_WEBSITE`).
  required final pulumi.Input<String> contentConfig,

  /// The timestamp of when the data store was created.
  required final pulumi.Input<String> createTime,

  /// The unique id of the data store.
  required final pulumi.Input<String> dataStoreId,

  /// The id of the default schema associated with the data store.
  required final pulumi.Input<String> defaultSchemaId,

  /// The display name of the data store.
  required final pulumi.Input<String> displayName,

  /// The industry vertical of the data store (e.g. `GENERIC`, `MEDIA`, `HEALTHCARE_FHIR`).
  required final pulumi.Input<String> industryVertical,

  /// The full resource name of the data store.
  required final pulumi.Input<String> name,

  /// The solutions the data store enrolls (e.g. `SOLUTION_TYPE_SEARCH`, `SOLUTION_TYPE_CHAT`, `SOLUTION_TYPE_RECOMMENDATION`).
  required final pulumi.Input<List<String>> solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentConfig': contentConfig,
      'createTime': createTime,
      'dataStoreId': dataStoreId,
      'defaultSchemaId': defaultSchemaId,
      'displayName': displayName,
      'industryVertical': industryVertical,
      'name': name,
      'solutionTypes': solutionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentConfig: pulumi.decodeInput(
        map['contentConfig'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      defaultSchemaId: pulumi.decodeInput(
        map['defaultSchemaId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      industryVertical: pulumi.decodeInput(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      solutionTypes: pulumi.decodeInput(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
