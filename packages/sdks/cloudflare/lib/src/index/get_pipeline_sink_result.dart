// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sink_config.dart';
import 'get_pipeline_sink_filter.dart';
import 'get_pipeline_sink_format.dart';
import 'get_pipeline_sink_schema.dart';
import 'get_pipeline_sink_used_by.dart';

/// Result data returned by getPipelineSink.
class const GetPipelineSinkResult({
  /// Specifies the public ID of the account.
  final String? accountId,

  /// Defines the configuration of the R2 Sink.
  final GetPipelineSinkConfig? config,
  final String? createdAt,
  final GetPipelineSinkFilter? filter,

  /// Defines the output data format of a sink.
  final GetPipelineSinkFormat? format,

  /// Specifies the publid ID of the sink.
  final String? id,

  /// Indicates the latest version of this sink.
  final int? latest,
  final String? modifiedAt,

  /// Defines the name of the Sink.
  final String? name,

  /// Defines the schema of the events in the data stream.
  final GetPipelineSinkSchema? schema,

  /// Specifies the publid ID of the sink.
  final String? sinkId,

  /// Specifies the type of sink.
  /// Available values: "r2", "r2*data*catalog", "basinCatalog".
  final String? type,

  /// Lists the pipelines that use this sink. Omitted when no pipeline uses it.
  final List<GetPipelineSinkUsedBy>? usedBies,

  /// Indicates the version of this sink.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'format': ?format?.toMap(),
      'id': ?id,
      'latest': ?latest,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'schema': ?schema?.toMap(),
      'sinkId': ?sinkId,
      'type': ?type,
      'usedBies': ?switch (usedBies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPipelineSinkUsedBy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetPipelineSinkConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetPipelineSinkFilter.fromMap,
      ),
      format: pulumi.decodeNullableObject(
        map['format'],
        GetPipelineSinkFormat.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latest: pulumi.decodeOptional(map['latest'], pulumi.decodeInt),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        GetPipelineSinkSchema.fromMap,
      ),
      sinkId: pulumi.decodeOptional(map['sinkId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usedBies: pulumi.decodeOptional(
        map['usedBies'],
        (value) =>
            pulumi.decodeObjectList(value, GetPipelineSinkUsedBy.fromMap),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
