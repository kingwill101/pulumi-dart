// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_lake_configuration.dart';
import 'clustering.dart';
import 'encryption_configuration.dart';
import 'external_data_configuration.dart';
import 'materialized_view_definition.dart';
import 'model_definition.dart';
import 'range_partitioning.dart';
import 'table_constraints.dart';
import 'table_reference.dart';
import 'table_schema.dart';
import 'time_partitioning.dart';
import 'view_definition.dart';

/// {@template pulumi_bigquery_v2_table_args_doc}
/// The set of arguments for Table.
/// {@endtemplate}
/// {@macro pulumi_bigquery_v2_table_args_doc}
class const TableArgs({
  /// [Optional] Specifies the configuration of a BigLake managed table.
  final pulumi.Input<BigLakeConfiguration?>? biglakeConfiguration,

  /// [Beta] Clustering specification for the table. Must be specified with partitioning, data in the table will be first partitioned and subsequently clustered.
  final pulumi.Input<Clustering?>? clustering,
  required final pulumi.Input<String> datasetId,

  /// [Optional] A user-friendly description of this table.
  final pulumi.Input<String?>? description,

  /// Custom encryption configuration (e.g., Cloud KMS keys).
  final pulumi.Input<EncryptionConfiguration?>? encryptionConfiguration,

  /// [Optional] The time when this table expires, in milliseconds since the epoch. If not present, the table will persist indefinitely. Expired tables will be deleted and their storage reclaimed. The defaultTableExpirationMs property of the encapsulating dataset can be used to set a default expirationTime on newly created tables.
  final pulumi.Input<String?>? expirationTime,

  /// [Optional] Describes the data format, location, and other properties of a table stored outside of BigQuery. By defining these properties, the data source can then be queried as if it were a standard BigQuery table.
  final pulumi.Input<ExternalDataConfiguration?>? externalDataConfiguration,

  /// [Optional] A descriptive name for this table.
  final pulumi.Input<String?>? friendlyName,

  /// The labels associated with this table. You can use these to organize and group your tables. Label keys and values can be no longer than 63 characters, can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. Label values are optional. Label keys must start with a letter and each label in the list must have a different key.
  final pulumi.Input<Map<String, String>?>? labels,

  /// [Optional] Materialized view definition.
  final pulumi.Input<MaterializedViewDefinition?>? materializedView,

  /// [Optional] Max staleness of data that could be returned when table or materialized view is queried (formatted as Google SQL Interval type).
  final pulumi.Input<String?>? maxStaleness,

  /// [Output-only, Beta] Present iff this table represents a ML model. Describes the training information for the model, and it is required to run 'PREDICT' queries.
  final pulumi.Input<ModelDefinition?>? model,
  final pulumi.Input<String?>? project,

  /// [TrustedTester] Range partitioning specification for this table. Only one of timePartitioning and rangePartitioning should be specified.
  final pulumi.Input<RangePartitioning?>? rangePartitioning,

  /// [Optional] If set to true, queries over this table require a partition filter that can be used for partition elimination to be specified.
  final pulumi.Input<bool?>? requirePartitionFilter,

  /// [Optional] The tags associated with this table. Tag keys are globally unique. See additional information on [tags](https://cloud.google.com/iam/docs/tags-access-control#definitions). An object containing a list of "key": value pairs. The key is the namespaced friendly name of the tag key, e.g. "12345/environment" where 12345 is parent id. The value is the friendly short name of the tag value, e.g. "production".
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// [Optional] Describes the schema of this table.
  final pulumi.Input<TableSchema?>? schema,

  /// [Optional] The table constraints on the table.
  final pulumi.Input<TableConstraints?>? tableConstraints,

  /// [Required] Reference describing the ID of this table.
  final pulumi.Input<TableReference?>? tableReference,

  /// Time-based partitioning specification for this table. Only one of timePartitioning and rangePartitioning should be specified.
  final pulumi.Input<TimePartitioning?>? timePartitioning,

  /// [Optional] The view definition.
  final pulumi.Input<ViewDefinition?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biglakeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BigLakeConfiguration,
            Map<String, dynamic>
          >(biglakeConfiguration, (value) => value.toMap()),
      'clustering':
          ?pulumi.Input.mapOptionalInputValue<Clustering, Map<String, dynamic>>(
            clustering,
            (value) => value.toMap(),
          ),
      'datasetId': datasetId,
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'expirationTime': ?expirationTime,
      'externalDataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExternalDataConfiguration,
            Map<String, dynamic>
          >(externalDataConfiguration, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'labels': ?labels,
      'materializedView':
          ?pulumi.Input.mapOptionalInputValue<
            MaterializedViewDefinition,
            Map<String, dynamic>
          >(materializedView, (value) => value.toMap()),
      'maxStaleness': ?maxStaleness,
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            ModelDefinition,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'project': ?project,
      'rangePartitioning':
          ?pulumi.Input.mapOptionalInputValue<
            RangePartitioning,
            Map<String, dynamic>
          >(rangePartitioning, (value) => value.toMap()),
      'requirePartitionFilter': ?requirePartitionFilter,
      'resourceTags': ?resourceTags,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            TableSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'tableConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            TableConstraints,
            Map<String, dynamic>
          >(tableConstraints, (value) => value.toMap()),
      'tableReference':
          ?pulumi.Input.mapOptionalInputValue<
            TableReference,
            Map<String, dynamic>
          >(tableReference, (value) => value.toMap()),
      'timePartitioning':
          ?pulumi.Input.mapOptionalInputValue<
            TimePartitioning,
            Map<String, dynamic>
          >(timePartitioning, (value) => value.toMap()),
      'view':
          ?pulumi.Input.mapOptionalInputValue<
            ViewDefinition,
            Map<String, dynamic>
          >(view, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biglakeConfiguration: pulumi.decodeOptionalObjectInput(
        map['biglakeConfiguration'],
        BigLakeConfiguration.fromMap,
      ),
      clustering: pulumi.decodeOptionalObjectInput(
        map['clustering'],
        Clustering.fromMap,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        EncryptionConfiguration.fromMap,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      externalDataConfiguration: pulumi.decodeOptionalObjectInput(
        map['externalDataConfiguration'],
        ExternalDataConfiguration.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      materializedView: pulumi.decodeOptionalObjectInput(
        map['materializedView'],
        MaterializedViewDefinition.fromMap,
      ),
      maxStaleness: pulumi.decodeOptionalInput(
        map['maxStaleness'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        ModelDefinition.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rangePartitioning: pulumi.decodeOptionalObjectInput(
        map['rangePartitioning'],
        RangePartitioning.fromMap,
      ),
      requirePartitionFilter: pulumi.decodeOptionalInput(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        TableSchema.fromMap,
      ),
      tableConstraints: pulumi.decodeOptionalObjectInput(
        map['tableConstraints'],
        TableConstraints.fromMap,
      ),
      tableReference: pulumi.decodeOptionalObjectInput(
        map['tableReference'],
        TableReference.fromMap,
      ),
      timePartitioning: pulumi.decodeOptionalObjectInput(
        map['timePartitioning'],
        TimePartitioning.fromMap,
      ),
      view: pulumi.decodeOptionalObjectInput(
        map['view'],
        ViewDefinition.fromMap,
      ),
    );
  }
}
