// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stream_format.dart';
import 'pipeline_stream_http.dart';
import 'pipeline_stream_schema.dart';
import 'pipeline_stream_worker_binding.dart';

/// Input properties used for looking up and filtering PipelineStream resources.
class const PipelineStreamState({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Indicates the endpoint URL of this stream.
  final pulumi.Input<String?>? endpoint,

  /// Defines the data format of the events.
  final pulumi.Input<PipelineStreamFormat?>? format,
  final pulumi.Input<PipelineStreamHttp?>? http,
  final pulumi.Input<String?>? modifiedAt,

  /// Specifies the name of the Stream.
  final pulumi.Input<String?>? name,

  /// Defines the schema of the events in the data stream.
  final pulumi.Input<PipelineStreamSchema?>? schema,

  /// Indicates the current version of this stream.
  final pulumi.Input<int?>? version,
  final pulumi.Input<PipelineStreamWorkerBinding?>? workerBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'endpoint': ?endpoint,
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'version': ?version,
      'workerBinding':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamWorkerBinding,
            Map<String, dynamic>
          >(workerBinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        PipelineStreamFormat.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        PipelineStreamHttp.fromMap,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        PipelineStreamSchema.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
      workerBinding: pulumi.decodeOptionalObjectInput(
        map['workerBinding'],
        PipelineStreamWorkerBinding.fromMap,
      ),
    );
  }
}
