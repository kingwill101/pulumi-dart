// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_topic_ingestion_data_source_setting.dart';
import 'get_topic_message_storage_policy.dart';
import 'get_topic_message_transform.dart';
import 'get_topic_schema_setting.dart';

/// Result data returned by getTopic.
class const GetTopicResult({
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetTopicIngestionDataSourceSetting>? ingestionDataSourceSettings,
  final String? kmsKeyName,
  final Map<String, String>? labels,
  final String? messageRetentionDuration,
  final List<GetTopicMessageStoragePolicy>? messageStoragePolicies,
  final List<GetTopicMessageTransform>? messageTransforms,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetTopicSchemaSetting>? schemaSettings,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'ingestionDataSourceSettings': ?switch (ingestionDataSourceSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTopicIngestionDataSourceSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'messageRetentionDuration': ?messageRetentionDuration,
      'messageStoragePolicies': ?switch (messageStoragePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTopicMessageStoragePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'messageTransforms': ?switch (messageTransforms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTopicMessageTransform,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'schemaSettings': ?switch (schemaSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTopicSchemaSetting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingestionDataSourceSettings: pulumi.decodeOptional(
        map['ingestionDataSourceSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicIngestionDataSourceSetting.fromMap,
        ),
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      messageRetentionDuration: pulumi.decodeOptional(
        map['messageRetentionDuration'],
        pulumi.decodeString,
      ),
      messageStoragePolicies: pulumi.decodeOptional(
        map['messageStoragePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicMessageStoragePolicy.fromMap,
        ),
      ),
      messageTransforms: pulumi.decodeOptional(
        map['messageTransforms'],
        (value) =>
            pulumi.decodeObjectList(value, GetTopicMessageTransform.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schemaSettings: pulumi.decodeOptional(
        map['schemaSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetTopicSchemaSetting.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
