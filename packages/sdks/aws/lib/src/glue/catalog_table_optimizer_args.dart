// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_optimizer_configuration.dart';

/// {@template pulumi_glue_catalog_table_optimizer_catalog_table_optimizer_args_doc}
/// The set of arguments for CatalogTableOptimizer.
/// {@endtemplate}
/// {@macro pulumi_glue_catalog_table_optimizer_catalog_table_optimizer_args_doc}
class const CatalogTableOptimizerArgs({
  /// Catalog ID of the table.
  required final pulumi.Input<String> catalogId,

  /// Configuration block that defines the table optimizer settings. See `configuration` Block for additional details.
  required final pulumi.Input<CatalogTableOptimizerConfiguration> configuration,

  /// Name of the database in the catalog in which the table resides.
  required final pulumi.Input<String> databaseName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the table.
  required final pulumi.Input<String> tableName,

  /// Type of table optimizer. Valid values are `compaction`, `retention`, and `orphanFileDeletion`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'configuration':
          pulumi.Input.mapInputValue<
            CatalogTableOptimizerConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'databaseName': databaseName,
      'region': ?region,
      'tableName': tableName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        CatalogTableOptimizerConfiguration.fromMap,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
