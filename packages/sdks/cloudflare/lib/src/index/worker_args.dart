// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_observability.dart';
import 'worker_previews_base_config.dart';
import 'worker_subdomain.dart';
import 'worker_tail_consumer.dart';

/// {@template pulumi_index_worker_worker_args_doc}
/// The set of arguments for Worker.
/// {@endtemplate}
/// {@macro pulumi_index_worker_worker_args_doc}
class const WorkerArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// If true, delete the Worker even when other Workers still reference it. Service bindings in those Workers may be left broken. Durable Object namespaces implemented by the deleted Worker are deleted even if other Workers reference them.
  final pulumi.Input<bool?>? force,

  /// Whether logpush is enabled for the Worker.
  final pulumi.Input<bool?>? logpush,

  /// Name of the Worker.
  required final pulumi.Input<String> name,

  /// Observability settings for the Worker.
  final pulumi.Input<WorkerObservability?>? observability,

  /// Template configuration used when creating new Previews for this Worker.
  final pulumi.Input<WorkerPreviewsBaseConfig?>? previewsBaseConfig,

  /// Subdomain settings for the Worker.
  final pulumi.Input<WorkerSubdomain?>? subdomain,

  /// Tags associated with the Worker.
  final pulumi.Input<List<String>?>? tags,

  /// Other Workers that should consume logs from the Worker.
  final pulumi.Input<List<WorkerTailConsumer>?>? tailConsumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'force': ?force,
      'logpush': ?logpush,
      'name': name,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      logpush: pulumi.decodeOptionalInput(map['logpush'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        WorkerObservability.fromMap,
      ),
      previewsBaseConfig: pulumi.decodeOptionalObjectInput(
        map['previewsBaseConfig'],
        WorkerPreviewsBaseConfig.fromMap,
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
    );
  }
}
