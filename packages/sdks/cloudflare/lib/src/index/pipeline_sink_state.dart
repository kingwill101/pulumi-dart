// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'pipeline_sink_config.dart';
import 'pipeline_sink_format.dart';
import 'pipeline_sink_schema.dart';
import 'pipeline_sink_used_by.dart';

/// Input properties used for looking up and filtering PipelineSink resources.
class PipelineSinkState {
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId;
  /// Defines the configuration of the R2 Sink.
  final pulumi.Input<PipelineSinkConfig?>? config;
  final pulumi.Input<String?>? createdAt;
  /// Defines the output data format of a sink.
  final pulumi.Input<PipelineSinkFormat?>? format;
  /// Indicates the latest version of this sink.
  final pulumi.Input<int?>? latest;
  final pulumi.Input<String?>? modifiedAt;
  /// Defines the name of the Sink.
  final pulumi.Input<String?>? name;
  /// Defines the schema of the events in the data stream.
  final pulumi.Input<PipelineSinkSchema?>? schema;
  /// Specifies the type of sink.
  /// Available values: "r2", "r2*data*catalog", "basinCatalog".
  final pulumi.Input<String?>? type;
  /// Lists the pipelines that use this sink. Omitted when no pipeline uses it.
  final pulumi.Input<List<PipelineSinkUsedBy>?>? usedBies;
  /// Indicates the version of this sink.
  final pulumi.Input<int?>? version;

  /// Creates a new [PipelineSinkState].
  /// [accountId] Specifies the public ID of the account.
  /// [config] Defines the configuration of the R2 Sink.
  /// [createdAt] Optional.
  /// [format] Defines the output data format of a sink.
  /// [latest] Indicates the latest version of this sink.
  /// [modifiedAt] Optional.
  /// [name] Defines the name of the Sink.
  /// [schema] Defines the schema of the events in the data stream.
  /// [type] Specifies the type of sink.
  /// [usedBies] Lists the pipelines that use this sink. Omitted when no pipeline uses it.
  /// [version] Indicates the version of this sink.
  const PipelineSinkState({
    this.accountId,
    this.config,
    this.createdAt,
    this.format,
    this.latest,
    this.modifiedAt,
    this.name,
    this.schema,
    this.type,
    this.usedBies,
    this.version,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?pulumi.Input.mapOptionalInputValue<PipelineSinkConfig, Map<String, dynamic>>(config, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'format': ?pulumi.Input.mapOptionalInputValue<PipelineSinkFormat, Map<String, dynamic>>(format, (value) => value.toMap()),
      'latest': ?latest,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'schema': ?pulumi.Input.mapOptionalInputValue<PipelineSinkSchema, Map<String, dynamic>>(schema, (value) => value.toMap()),
      'type': ?type,
      'usedBies': ?pulumi.Input.mapOptionalInputValue<List<PipelineSinkUsedBy>, List<Map<String, dynamic>>>(usedBies, (value) => pulumi.Input.encodeList<PipelineSinkUsedBy, Map<String, dynamic>>(value, (value) => value.toMap())),
      'version': ?version,
    };
  }

  factory PipelineSinkState.fromMap(Map<String, dynamic> map) {
    return PipelineSinkState(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      config: (() { final guardedValue = map['config']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PipelineSinkConfig.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      format: (() { final guardedValue = map['format']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PipelineSinkFormat.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      latest: (() { final guardedValue = map['latest']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      modifiedAt: (() { final guardedValue = map['modifiedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      schema: (() { final guardedValue = map['schema']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PipelineSinkSchema.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      usedBies: (() { final guardedValue = map['usedBies']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<PipelineSinkUsedBy>(guardedValue, (value) => PipelineSinkUsedBy.fromMap((value as Map).cast<String, dynamic>()))); })(),
      version: (() { final guardedValue = map['version']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
