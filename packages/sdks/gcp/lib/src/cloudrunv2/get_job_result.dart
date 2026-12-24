// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_binary_authorization.dart';
import 'get_job_condition.dart';
import 'get_job_latest_created_execution.dart';
import 'get_job_template.dart';
import 'get_job_terminal_condition.dart';

/// Result data returned by getJob.
class const GetJobResult({
  final Map<String, String>? annotations,
  final List<GetJobBinaryAuthorization>? binaryAuthorizations,
  final String? client,
  final String? clientVersion,
  final List<GetJobCondition>? conditions,
  final String? createTime,
  final String? creator,
  final String? deleteTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? etag,
  final int? executionCount,
  final String? expireTime,
  final String? functionalType,
  final String? generation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? lastModifier,
  final List<GetJobLatestCreatedExecution>? latestCreatedExecutions,
  final String? launchStage,
  final String? location,
  final String? name,
  final String? observedGeneration,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final bool? reconciling,
  final String? runExecutionToken,
  final String? startExecutionToken,
  final Map<String, String>? tags,
  final List<GetJobTemplate>? templates,
  final List<GetJobTerminalCondition>? terminalConditions,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorizations': ?switch (binaryAuthorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobBinaryAuthorization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetJobCondition, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'creator': ?creator,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'executionCount': ?executionCount,
      'expireTime': ?expireTime,
      'functionalType': ?functionalType,
      'generation': ?generation,
      'id': ?id,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedExecutions': ?switch (latestCreatedExecutions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobLatestCreatedExecution,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'launchStage': ?launchStage,
      'location': ?location,
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'runExecutionToken': ?runExecutionToken,
      'startExecutionToken': ?startExecutionToken,
      'tags': ?tags,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetJobTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'terminalConditions': ?switch (terminalConditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobTerminalCondition,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorizations: pulumi.decodeOptional(
        map['binaryAuthorizations'],
        (value) =>
            pulumi.decodeObjectList(value, GetJobBinaryAuthorization.fromMap),
      ),
      client: pulumi.decodeOptional(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, GetJobCondition.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      executionCount: pulumi.decodeOptional(
        map['executionCount'],
        pulumi.decodeInt,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      functionalType: pulumi.decodeOptional(
        map['functionalType'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptional(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedExecutions: pulumi.decodeOptional(
        map['latestCreatedExecutions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobLatestCreatedExecution.fromMap,
        ),
      ),
      launchStage: pulumi.decodeOptional(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptional(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      runExecutionToken: pulumi.decodeOptional(
        map['runExecutionToken'],
        pulumi.decodeString,
      ),
      startExecutionToken: pulumi.decodeOptional(
        map['startExecutionToken'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(value, GetJobTemplate.fromMap),
      ),
      terminalConditions: pulumi.decodeOptional(
        map['terminalConditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetJobTerminalCondition.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
