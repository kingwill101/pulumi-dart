// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_sink_config.dart';
import 'pipeline_sink_format.dart';
import 'pipeline_sink_schema.dart';

/// {@template pulumi_index_pipeline_sink_pipeline_sink_args_doc}
/// The set of arguments for PipelineSink.
/// {@endtemplate}
/// {@macro pulumi_index_pipeline_sink_pipeline_sink_args_doc}
class const PipelineSinkArgs({
  /// Specifies the public ID of the account.
  required final pulumi.Input<String> accountId,

  /// Defines the configuration of the R2 Sink.
  final pulumi.Input<PipelineSinkConfig?>? config,

  /// Defines the output data format of a sink.
  final pulumi.Input<PipelineSinkFormat?>? format,

  /// Defines the name of the Sink.
  required final pulumi.Input<String> name,

  /// Defines the schema of the events in the data stream.
  final pulumi.Input<PipelineSinkSchema?>? schema,

  /// Specifies the type of sink.
  /// Available values: "r2", "r2*data*catalog", "basinCatalog".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'name': name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        PipelineSinkConfig.fromMap,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        PipelineSinkFormat.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        PipelineSinkSchema.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
