// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_streams_result_format.dart';
import 'get_pipeline_streams_result_http.dart';
import 'get_pipeline_streams_result_schema.dart';
import 'get_pipeline_streams_result_worker_binding.dart';

class const GetPipelineStreamsResult({
  required final pulumi.Input<String> createdAt,

  /// Indicates the endpoint URL of this stream.
  required final pulumi.Input<String> endpoint,

  /// Defines the data format of the events.
  required final pulumi.Input<GetPipelineStreamsResultFormat> format,
  required final pulumi.Input<GetPipelineStreamsResultHttp> http,

  /// Indicates a unique identifier for this stream.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedAt,

  /// Indicates the name of the Stream.
  required final pulumi.Input<String> name,

  /// Defines the schema of the events in the data stream.
  required final pulumi.Input<GetPipelineStreamsResultSchema> schema,

  /// Indicates the current version of this stream.
  required final pulumi.Input<int> version,
  required final pulumi.Input<GetPipelineStreamsResultWorkerBinding>
  workerBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'endpoint': endpoint,
      'format':
          pulumi.Input.mapInputValue<
            GetPipelineStreamsResultFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'http':
          pulumi.Input.mapInputValue<
            GetPipelineStreamsResultHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'id': id,
      'modifiedAt': modifiedAt,
      'name': name,
      'schema':
          pulumi.Input.mapInputValue<
            GetPipelineStreamsResultSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'version': version,
      'workerBinding':
          pulumi.Input.mapInputValue<
            GetPipelineStreamsResultWorkerBinding,
            Map<String, dynamic>
          >(workerBinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      format: pulumi.decodeObjectInput(
        map['format'],
        GetPipelineStreamsResultFormat.fromMap,
      ),
      http: pulumi.decodeObjectInput(
        map['http'],
        GetPipelineStreamsResultHttp.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        GetPipelineStreamsResultSchema.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
      workerBinding: pulumi.decodeObjectInput(
        map['workerBinding'],
        GetPipelineStreamsResultWorkerBinding.fromMap,
      ),
    );
  }
}
