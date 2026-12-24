// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_result_observability.dart';
import 'get_workers_result_previews_base_config.dart';
import 'get_workers_result_references.dart';
import 'get_workers_result_subdomain.dart';
import 'get_workers_result_tail_consumer.dart';

class const GetWorkersResult({
  /// When the Worker was created.
  required final pulumi.Input<String> createdOn,

  /// When the Worker's most recent deployment was created. `null` if the Worker has never been deployed.
  required final pulumi.Input<String> deployedOn,

  /// Immutable ID of the Worker.
  required final pulumi.Input<String> id,

  /// Whether logpush is enabled for the Worker.
  required final pulumi.Input<bool> logpush,

  /// Name of the Worker.
  required final pulumi.Input<String> name,

  /// Observability settings for the Worker.
  required final pulumi.Input<GetWorkersResultObservability> observability,

  /// Template configuration used when creating new Previews for this Worker.
  required final pulumi.Input<GetWorkersResultPreviewsBaseConfig>
  previewsBaseConfig,

  /// Other resources that reference the Worker and depend on it existing.
  required final pulumi.Input<GetWorkersResultReferences> references,

  /// Subdomain settings for the Worker.
  required final pulumi.Input<GetWorkersResultSubdomain> subdomain,

  /// Tags associated with the Worker.
  required final pulumi.Input<List<String>> tags,

  /// Other Workers that should consume logs from the Worker.
  required final pulumi.Input<List<GetWorkersResultTailConsumer>> tailConsumers,

  /// When the Worker was most recently updated.
  required final pulumi.Input<String> updatedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'deployedOn': deployedOn,
      'id': id,
      'logpush': logpush,
      'name': name,
      'observability':
          pulumi.Input.mapInputValue<
            GetWorkersResultObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'previewsBaseConfig':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfig,
            Map<String, dynamic>
          >(previewsBaseConfig, (value) => value.toMap()),
      'references':
          pulumi.Input.mapInputValue<
            GetWorkersResultReferences,
            Map<String, dynamic>
          >(references, (value) => value.toMap()),
      'subdomain':
          pulumi.Input.mapInputValue<
            GetWorkersResultSubdomain,
            Map<String, dynamic>
          >(subdomain, (value) => value.toMap()),
      'tags': tags,
      'tailConsumers':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedOn': updatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deployedOn: pulumi.decodeInput(map['deployedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logpush: pulumi.decodeInput(map['logpush'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observability: pulumi.decodeObjectInput(
        map['observability'],
        GetWorkersResultObservability.fromMap,
      ),
      previewsBaseConfig: pulumi.decodeObjectInput(
        map['previewsBaseConfig'],
        GetWorkersResultPreviewsBaseConfig.fromMap,
      ),
      references: pulumi.decodeObjectInput(
        map['references'],
        GetWorkersResultReferences.fromMap,
      ),
      subdomain: pulumi.decodeObjectInput(
        map['subdomain'],
        GetWorkersResultSubdomain.fromMap,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tailConsumers: pulumi.decodeInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultTailConsumer.fromMap,
        ),
      ),
      updatedOn: pulumi.decodeInput(map['updatedOn'], pulumi.decodeString),
    );
  }
}
