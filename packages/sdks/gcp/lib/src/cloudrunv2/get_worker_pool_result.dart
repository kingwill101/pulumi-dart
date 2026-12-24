// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_binary_authorization.dart';
import 'get_worker_pool_condition.dart';
import 'get_worker_pool_instance_split.dart';
import 'get_worker_pool_instance_split_status.dart';
import 'get_worker_pool_scaling.dart';
import 'get_worker_pool_template.dart';
import 'get_worker_pool_terminal_condition.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolResult({
  final Map<String, String>? annotations,
  final List<GetWorkerPoolBinaryAuthorization>? binaryAuthorizations,
  final String? client,
  final String? clientVersion,
  final List<GetWorkerPoolCondition>? conditions,
  final String? createTime,
  final String? creator,
  final String? deleteTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? description,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? etag,
  final String? expireTime,
  final String? generation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetWorkerPoolInstanceSplitStatus>? instanceSplitStatuses,
  final List<GetWorkerPoolInstanceSplit>? instanceSplits,
  final Map<String, String>? labels,
  final String? lastModifier,
  final String? latestCreatedRevision,
  final String? latestReadyRevision,
  final String? launchStage,
  final String? location,
  final String? name,
  final String? observedGeneration,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final bool? reconciling,
  final List<GetWorkerPoolScaling>? scalings,
  final List<GetWorkerPoolTemplate>? templates,
  final List<GetWorkerPoolTerminalCondition>? terminalConditions,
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
            GetWorkerPoolBinaryAuthorization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkerPoolCondition, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'creator': ?creator,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'generation': ?generation,
      'id': ?id,
      'instanceSplitStatuses': ?switch (instanceSplitStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolInstanceSplitStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceSplits': ?switch (instanceSplits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolInstanceSplit,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedRevision': ?latestCreatedRevision,
      'latestReadyRevision': ?latestReadyRevision,
      'launchStage': ?launchStage,
      'location': ?location,
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'scalings': ?switch (scalings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkerPoolScaling, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkerPoolTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'terminalConditions': ?switch (terminalConditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolTerminalCondition,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolBinaryAuthorization.fromMap,
        ),
      ),
      client: pulumi.decodeOptional(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolCondition.fromMap),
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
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
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceSplitStatuses: pulumi.decodeOptional(
        map['instanceSplitStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolInstanceSplitStatus.fromMap,
        ),
      ),
      instanceSplits: pulumi.decodeOptional(
        map['instanceSplits'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolInstanceSplit.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptional(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedRevision: pulumi.decodeOptional(
        map['latestCreatedRevision'],
        pulumi.decodeString,
      ),
      latestReadyRevision: pulumi.decodeOptional(
        map['latestReadyRevision'],
        pulumi.decodeString,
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
      scalings: pulumi.decodeOptional(
        map['scalings'],
        (value) => pulumi.decodeObjectList(value, GetWorkerPoolScaling.fromMap),
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolTemplate.fromMap),
      ),
      terminalConditions: pulumi.decodeOptional(
        map['terminalConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTerminalCondition.fromMap,
        ),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
