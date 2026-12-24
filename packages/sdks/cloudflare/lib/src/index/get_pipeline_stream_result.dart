// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_stream_filter.dart';
import 'get_pipeline_stream_format.dart';
import 'get_pipeline_stream_http.dart';
import 'get_pipeline_stream_schema.dart';
import 'get_pipeline_stream_worker_binding.dart';

/// Result data returned by getPipelineStream.
class const GetPipelineStreamResult({
  /// Specifies the public ID of the account.
  final String? accountId,
  final String? createdAt,

  /// Indicates the endpoint URL of this stream.
  final String? endpoint,
  final GetPipelineStreamFilter? filter,

  /// Defines the data format of the events.
  final GetPipelineStreamFormat? format,
  final GetPipelineStreamHttp? http,

  /// Specifies the public ID of the stream.
  final String? id,
  final String? modifiedAt,

  /// Indicates the name of the Stream.
  final String? name,

  /// Defines the schema of the events in the data stream.
  final GetPipelineStreamSchema? schema,

  /// Specifies the public ID of the stream.
  final String? streamId,

  /// Indicates the current version of this stream.
  final int? version,
  final GetPipelineStreamWorkerBinding? workerBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'endpoint': ?endpoint,
      'filter': ?filter?.toMap(),
      'format': ?format?.toMap(),
      'http': ?http?.toMap(),
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'schema': ?schema?.toMap(),
      'streamId': ?streamId,
      'version': ?version,
      'workerBinding': ?workerBinding?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetPipelineStreamFilter.fromMap,
      ),
      format: pulumi.decodeNullableObject(
        map['format'],
        GetPipelineStreamFormat.fromMap,
      ),
      http: pulumi.decodeNullableObject(
        map['http'],
        GetPipelineStreamHttp.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        GetPipelineStreamSchema.fromMap,
      ),
      streamId: pulumi.decodeOptional(map['streamId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
      workerBinding: pulumi.decodeNullableObject(
        map['workerBinding'],
        GetPipelineStreamWorkerBinding.fromMap,
      ),
    );
  }
}
