// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_index_deployed_index.dart';
import 'get_ai_index_encryption_spec.dart';
import 'get_ai_index_index_stat.dart';
import 'get_ai_index_metadata.dart';

/// Result data returned by getAiIndex.
class const GetAiIndexResult({
  final String? createTime,
  final String? deletionPolicy,
  final List<GetAiIndexDeployedIndex>? deployedIndexes,
  final String? description,
  final String? displayName,
  final Map<String, String>? effectiveLabels,
  final List<GetAiIndexEncryptionSpec>? encryptionSpecs,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAiIndexIndexStat>? indexStats,
  final String? indexUpdateMethod,
  final Map<String, String>? labels,
  final String? metadataSchemaUri,
  final List<GetAiIndexMetadata>? metadatas,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deployedIndexes': ?switch (deployedIndexes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiIndexDeployedIndex,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'encryptionSpecs': ?switch (encryptionSpecs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiIndexEncryptionSpec,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'indexStats': ?switch (indexStats) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAiIndexIndexStat, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'indexUpdateMethod': ?indexUpdateMethod,
      'labels': ?labels,
      'metadataSchemaUri': ?metadataSchemaUri,
      'metadatas': ?switch (metadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAiIndexMetadata, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deployedIndexes: pulumi.decodeOptional(
        map['deployedIndexes'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiIndexDeployedIndex.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionSpecs: pulumi.decodeOptional(
        map['encryptionSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiIndexEncryptionSpec.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexStats: pulumi.decodeOptional(
        map['indexStats'],
        (value) => pulumi.decodeObjectList(value, GetAiIndexIndexStat.fromMap),
      ),
      indexUpdateMethod: pulumi.decodeOptional(
        map['indexUpdateMethod'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadataSchemaUri: pulumi.decodeOptional(
        map['metadataSchemaUri'],
        pulumi.decodeString,
      ),
      metadatas: pulumi.decodeOptional(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(value, GetAiIndexMetadata.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
