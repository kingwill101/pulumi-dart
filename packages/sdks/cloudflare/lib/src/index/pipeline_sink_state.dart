// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_sink_config.dart';
import 'pipeline_sink_format.dart';
import 'pipeline_sink_schema.dart';
import 'pipeline_sink_used_by.dart';

/// Input properties used for looking up and filtering PipelineSink resources.
class const PipelineSinkState({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,

  /// Defines the configuration of the R2 Sink.
  final pulumi.Input<PipelineSinkConfig?>? config,
  final pulumi.Input<String?>? createdAt,

  /// Defines the output data format of a sink.
  final pulumi.Input<PipelineSinkFormat?>? format,

  /// Indicates the latest version of this sink.
  final pulumi.Input<int?>? latest,
  final pulumi.Input<String?>? modifiedAt,

  /// Defines the name of the Sink.
  final pulumi.Input<String?>? name,

  /// Defines the schema of the events in the data stream.
  final pulumi.Input<PipelineSinkSchema?>? schema,

  /// Specifies the type of sink.
  /// Available values: "r2", "r2*data*catalog", "basinCatalog".
  final pulumi.Input<String?>? type,

  /// Lists the pipelines that use this sink. Omitted when no pipeline uses it.
  final pulumi.Input<List<PipelineSinkUsedBy>?>? usedBies,

  /// Indicates the version of this sink.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'latest': ?latest,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'type': ?type,
      'usedBies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineSinkUsedBy>,
            List<Map<String, dynamic>>
          >(
            usedBies,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineSinkUsedBy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        PipelineSinkConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        PipelineSinkFormat.fromMap,
      ),
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeInt),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        PipelineSinkSchema.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      usedBies: pulumi.decodeOptionalInput(
        map['usedBies'],
        (value) => pulumi.decodeObjectList(value, PipelineSinkUsedBy.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
