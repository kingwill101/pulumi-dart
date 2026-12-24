// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_snowflake_schema_column.dart';

/// {@template pulumi_datafactory_dataset_snowflake_dataset_snowflake_args_doc}
/// The set of arguments for DatasetSnowflake.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_snowflake_dataset_snowflake_args_doc}
class const DatasetSnowflakeArgs({
  /// A map of additional properties to associate with the Data Factory Dataset Snowflake.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Dataset Snowflake.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset Snowflake.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// The Data Factory Linked Service name in which to associate the Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Dataset Snowflake. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Dataset Snowflake.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A `schemaColumn` block as defined below.
  final pulumi.Input<List<DatasetSnowflakeSchemaColumn>?>? schemaColumns,

  /// The schema name of the Data Factory Dataset Snowflake.
  final pulumi.Input<String?>? schemaName,

  /// The table name of the Data Factory Dataset Snowflake.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'parameters': ?parameters,
      'schemaColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetSnowflakeSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            schemaColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetSnowflakeSchemaColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaName': ?schemaName,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schemaColumns: pulumi.decodeOptionalInput(
        map['schemaColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          DatasetSnowflakeSchemaColumn.fromMap,
        ),
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
