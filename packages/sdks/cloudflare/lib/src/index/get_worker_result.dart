// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_filter.dart';
import 'get_worker_observability.dart';
import 'get_worker_previews_base_config.dart';
import 'get_worker_references.dart';
import 'get_worker_subdomain.dart';
import 'get_worker_tail_consumer.dart';

/// Result data returned by getWorker.
class const GetWorkerResult({
  /// Identifier.
  final String? accountId,

  /// When the Worker was created.
  final String? createdOn,

  /// When the Worker's most recent deployment was created. `null` if the Worker has never been deployed.
  final String? deployedOn,
  final GetWorkerFilter? filter,

  /// Lookup identifier for the Worker, which can be ID or name. Use immutableId for the immutable Worker ID returned by the API.
  final String? id,

  /// Immutable ID of the Worker returned by the API, independent of whether workerId is an ID or name. Use this ID when scoping account API tokens to the Worker.
  final String? immutableId,

  /// Whether logpush is enabled for the Worker.
  final bool? logpush,

  /// Name of the Worker.
  final String? name,

  /// Observability settings for the Worker.
  final GetWorkerObservability? observability,

  /// Template configuration used when creating new Previews for this Worker.
  final GetWorkerPreviewsBaseConfig? previewsBaseConfig,

  /// Other resources that reference the Worker and depend on it existing.
  final GetWorkerReferences? references,

  /// Subdomain settings for the Worker.
  final GetWorkerSubdomain? subdomain,

  /// Tags associated with the Worker.
  final List<String>? tags,

  /// Other Workers that should consume logs from the Worker.
  final List<GetWorkerTailConsumer>? tailConsumers,

  /// When the Worker was most recently updated.
  final String? updatedOn,

  /// Identifier for the Worker, which can be ID or name.
  final String? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'deployedOn': ?deployedOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'immutableId': ?immutableId,
      'logpush': ?logpush,
      'name': ?name,
      'observability': ?observability?.toMap(),
      'previewsBaseConfig': ?previewsBaseConfig?.toMap(),
      'references': ?references?.toMap(),
      'subdomain': ?subdomain?.toMap(),
      'tags': ?tags,
      'tailConsumers': ?switch (tailConsumers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkerTailConsumer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updatedOn': ?updatedOn,
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deployedOn: pulumi.decodeOptional(map['deployedOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWorkerFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      immutableId: pulumi.decodeOptional(
        map['immutableId'],
        pulumi.decodeString,
      ),
      logpush: pulumi.decodeOptional(map['logpush'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observability: pulumi.decodeNullableObject(
        map['observability'],
        GetWorkerObservability.fromMap,
      ),
      previewsBaseConfig: pulumi.decodeNullableObject(
        map['previewsBaseConfig'],
        GetWorkerPreviewsBaseConfig.fromMap,
      ),
      references: pulumi.decodeNullableObject(
        map['references'],
        GetWorkerReferences.fromMap,
      ),
      subdomain: pulumi.decodeNullableObject(
        map['subdomain'],
        GetWorkerSubdomain.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tailConsumers: pulumi.decodeOptional(
        map['tailConsumers'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerTailConsumer.fromMap),
      ),
      updatedOn: pulumi.decodeOptional(map['updatedOn'], pulumi.decodeString),
      workerId: pulumi.decodeOptional(map['workerId'], pulumi.decodeString),
    );
  }
}
