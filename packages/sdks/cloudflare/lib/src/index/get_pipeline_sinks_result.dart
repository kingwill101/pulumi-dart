// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sinks_result_config.dart';
import 'get_pipeline_sinks_result_format.dart';
import 'get_pipeline_sinks_result_schema.dart';

class const GetPipelineSinksResult({
  /// Defines the configuration of the R2 Sink.
  required final pulumi.Input<GetPipelineSinksResultConfig> config,
  required final pulumi.Input<String> createdAt,

  /// Defines the output data format of a sink.
  required final pulumi.Input<GetPipelineSinksResultFormat> format,

  /// Indicates a unique identifier for this sink.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedAt,

  /// Defines the name of the Sink.
  required final pulumi.Input<String> name,

  /// Defines the schema of the events in the data stream.
  required final pulumi.Input<GetPipelineSinksResultSchema> schema,

  /// Specifies the type of sink.
  /// Available values: "r2", "r2*data*catalog", "basinCatalog".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createdAt': createdAt,
      'format':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'id': id,
      'modifiedAt': modifiedAt,
      'name': name,
      'schema':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetPipelineSinksResultConfig.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      format: pulumi.decodeObjectInput(
        map['format'],
        GetPipelineSinksResultFormat.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        GetPipelineSinksResultSchema.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
