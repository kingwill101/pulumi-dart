// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_replication.dart';
import 'get_secret_rotation.dart';
import 'get_secret_topic.dart';

/// Result data returned by getSecret.
class const GetSecretResult({
  final Map<String, String>? annotations,
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? expireTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetSecretReplication>? replications,
  final List<GetSecretRotation>? rotations,
  final String? secretId,
  final String? secretType,
  final Map<String, String>? tags,
  final List<GetSecretTopic>? topics,
  final String? ttl,
  final Map<String, String>? versionAliases,
  final String? versionDestroyTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'expireTime': ?expireTime,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'replications': ?switch (replications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretReplication, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rotations': ?switch (rotations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretRotation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'secretId': ?secretId,
      'secretType': ?secretType,
      'tags': ?tags,
      'topics': ?switch (topics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretTopic, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ttl': ?ttl,
      'versionAliases': ?versionAliases,
      'versionDestroyTtl': ?versionDestroyTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      replications: pulumi.decodeOptional(
        map['replications'],
        (value) => pulumi.decodeObjectList(value, GetSecretReplication.fromMap),
      ),
      rotations: pulumi.decodeOptional(
        map['rotations'],
        (value) => pulumi.decodeObjectList(value, GetSecretRotation.fromMap),
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      secretType: pulumi.decodeOptional(map['secretType'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptional(
        map['topics'],
        (value) => pulumi.decodeObjectList(value, GetSecretTopic.fromMap),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      versionAliases: pulumi.decodeOptional(
        map['versionAliases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionDestroyTtl: pulumi.decodeOptional(
        map['versionDestroyTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
