// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_sql_collector_properties.dart';

/// {@template pulumi_migrate_import_sql_collector_operation_args_doc}
/// The set of arguments for ImportSqlCollectorOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_import_sql_collector_operation_args_doc}
class const ImportSqlCollectorOperationArgs({
  /// Import SQL Collector arm name.
  final pulumi.Input<String?>? importSqlCollectorsName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ImportSqlCollectorProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importSqlCollectorsName': ?importSqlCollectorsName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ImportSqlCollectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importSqlCollectorsName: pulumi.decodeOptionalInput(
        map['importSqlCollectorsName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ImportSqlCollectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
