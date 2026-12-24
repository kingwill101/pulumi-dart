// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restored_logs.dart';
import 'schema.dart';
import 'search_results.dart';

/// {@template pulumi_operationalinsights_table_args_doc}
/// The set of arguments for Table.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_table_args_doc}
class const TableArgs({
  /// Instruct the system how to handle and charge the logs ingested to this table.
  final pulumi.Input<dynamic>? plan,

  /// The protection level of the table. Determines the default data access isolation behavior.
  final pulumi.Input<dynamic>? protectionLevel,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Parameters of the restore operation that initiated this table.
  final pulumi.Input<RestoredLogs?>? restoredLogs,

  /// In Analytics table: the tables analytics retention in days, between 4 and 730. Setting this property to -1 will default to the workspace retention. In Basic and Auxiliary table: read only property.
  final pulumi.Input<int?>? retentionInDays,

  /// Table schema.
  final pulumi.Input<Schema?>? schema,

  /// Parameters of the search job that initiated this table.
  final pulumi.Input<SearchResults?>? searchResults,

  /// The name of the table.
  final pulumi.Input<String?>? tableName,

  /// The table total retention in days, between 4 and 4383. Setting this property to -1 will default to retentionInDays.
  final pulumi.Input<int?>? totalRetentionInDays,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plan': ?plan,
      'protectionLevel': ?protectionLevel,
      'resourceGroupName': resourceGroupName,
      'restoredLogs':
          ?pulumi.Input.mapOptionalInputValue<
            RestoredLogs,
            Map<String, dynamic>
          >(restoredLogs, (value) => value.toMap()),
      'retentionInDays': ?retentionInDays,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<Schema, Map<String, dynamic>>(
            schema,
            (value) => value.toMap(),
          ),
      'searchResults':
          ?pulumi.Input.mapOptionalInputValue<
            SearchResults,
            Map<String, dynamic>
          >(searchResults, (value) => value.toMap()),
      'tableName': ?tableName,
      'totalRetentionInDays': ?totalRetentionInDays,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plan: pulumi.decodeOptionalInput(map['plan'], (value) => value),
      protectionLevel: pulumi.decodeOptionalInput(
        map['protectionLevel'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restoredLogs: pulumi.decodeOptionalObjectInput(
        map['restoredLogs'],
        RestoredLogs.fromMap,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      schema: pulumi.decodeOptionalObjectInput(map['schema'], Schema.fromMap),
      searchResults: pulumi.decodeOptionalObjectInput(
        map['searchResults'],
        SearchResults.fromMap,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      totalRetentionInDays: pulumi.decodeOptionalInput(
        map['totalRetentionInDays'],
        pulumi.decodeInt,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
