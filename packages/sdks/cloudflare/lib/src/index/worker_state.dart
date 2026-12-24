// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_observability.dart';
import 'worker_previews_base_config.dart';
import 'worker_references.dart';
import 'worker_subdomain.dart';
import 'worker_tail_consumer.dart';

/// Input properties used for looking up and filtering Worker resources.
class const WorkerState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// When the Worker was created.
  final pulumi.Input<String?>? createdOn,

  /// When the Worker's most recent deployment was created. `null` if the Worker has never been deployed.
  final pulumi.Input<String?>? deployedOn,

  /// If true, delete the Worker even when other Workers still reference it. Service bindings in those Workers may be left broken. Durable Object namespaces implemented by the deleted Worker are deleted even if other Workers reference them.
  final pulumi.Input<bool?>? force,

  /// Whether logpush is enabled for the Worker.
  final pulumi.Input<bool?>? logpush,

  /// Name of the Worker.
  final pulumi.Input<String?>? name,

  /// Observability settings for the Worker.
  final pulumi.Input<WorkerObservability?>? observability,

  /// Template configuration used when creating new Previews for this Worker.
  final pulumi.Input<WorkerPreviewsBaseConfig?>? previewsBaseConfig,

  /// Other resources that reference the Worker and depend on it existing.
  final pulumi.Input<WorkerReferences?>? references,

  /// Subdomain settings for the Worker.
  final pulumi.Input<WorkerSubdomain?>? subdomain,

  /// Tags associated with the Worker.
  final pulumi.Input<List<String>?>? tags,

  /// Other Workers that should consume logs from the Worker.
  final pulumi.Input<List<WorkerTailConsumer>?>? tailConsumers,

  /// When the Worker was most recently updated.
  final pulumi.Input<String?>? updatedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'deployedOn': ?deployedOn,
      'force': ?force,
      'logpush': ?logpush,
      'name': ?name,
      'observability':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'previewsBaseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfig,
            Map<String, dynamic>
          >(previewsBaseConfig, (value) => value.toMap()),
      'references':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerReferences,
            Map<String, dynamic>
          >(references, (value) => value.toMap()),
      'subdomain':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerSubdomain,
            Map<String, dynamic>
          >(subdomain, (value) => value.toMap()),
      'tags': ?tags,
      'tailConsumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedOn': ?updatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deployedOn: pulumi.decodeOptionalInput(
        map['deployedOn'],
        pulumi.decodeString,
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      logpush: pulumi.decodeOptionalInput(map['logpush'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        WorkerObservability.fromMap,
      ),
      previewsBaseConfig: pulumi.decodeOptionalObjectInput(
        map['previewsBaseConfig'],
        WorkerPreviewsBaseConfig.fromMap,
      ),
      references: pulumi.decodeOptionalObjectInput(
        map['references'],
        WorkerReferences.fromMap,
      ),
      subdomain: pulumi.decodeOptionalObjectInput(
        map['subdomain'],
        WorkerSubdomain.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tailConsumers: pulumi.decodeOptionalInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(value, WorkerTailConsumer.fromMap),
      ),
      updatedOn: pulumi.decodeOptionalInput(
        map['updatedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
