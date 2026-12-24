// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stream_format.dart';
import 'pipeline_stream_http.dart';
import 'pipeline_stream_schema.dart';
import 'pipeline_stream_worker_binding.dart';

/// {@template pulumi_index_pipeline_stream_pipeline_stream_args_doc}
/// The set of arguments for PipelineStream.
/// {@endtemplate}
/// {@macro pulumi_index_pipeline_stream_pipeline_stream_args_doc}
class const PipelineStreamArgs({
  /// Specifies the public ID of the account.
  required final pulumi.Input<String> accountId,

  /// Defines the data format of the events.
  final pulumi.Input<PipelineStreamFormat?>? format,
  final pulumi.Input<PipelineStreamHttp?>? http,

  /// Specifies the name of the Stream.
  required final pulumi.Input<String> name,

  /// Defines the schema of the events in the data stream.
  final pulumi.Input<PipelineStreamSchema?>? schema,
  final pulumi.Input<PipelineStreamWorkerBinding?>? workerBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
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
      'name': name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'workerBinding':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStreamWorkerBinding,
            Map<String, dynamic>
          >(workerBinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        PipelineStreamFormat.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        PipelineStreamHttp.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        PipelineStreamSchema.fromMap,
      ),
      workerBinding: pulumi.decodeOptionalObjectInput(
        map['workerBinding'],
        PipelineStreamWorkerBinding.fromMap,
      ),
    );
  }
}
