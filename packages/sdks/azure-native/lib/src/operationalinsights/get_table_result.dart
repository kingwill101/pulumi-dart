// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restored_logs_response.dart';
import 'result_statistics_response.dart';
import 'schema_response.dart';
import 'search_results_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// The tables long-term retention in days. Calculated as (totalRetentionInDays-retentionInDays).
  final int? archiveRetentionInDays,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The timestamp that table plan was last modified (UTC).
  final String? lastPlanModifiedDate,

  /// The name of the resource
  final String? name,

  /// Instruct the system how to handle and charge the logs ingested to this table.
  final String? plan,

  /// The protection level of the table. Determines the default data access isolation behavior.
  final String? protectionLevel,

  /// Table's current provisioning state. If set to 'updating', indicates a resource lock due to ongoing operation, forbidding any update to the table until the ongoing operation is concluded.
  final String? provisioningState,

  /// Parameters of the restore operation that initiated this table.
  final RestoredLogsResponse? restoredLogs,

  /// Search job execution statistics.
  final ResultStatisticsResponse? resultStatistics,

  /// In Analytics table: the tables analytics retention in days, between 4 and 730. Setting this property to -1 will default to the workspace retention. In Basic and Auxiliary table: read only property.
  final int? retentionInDays,

  /// True - Value originates from workspace retention in days, False - Customer specific.
  final bool? retentionInDaysAsDefault,

  /// Table schema.
  final SchemaResponse? schema,

  /// Parameters of the search job that initiated this table.
  final SearchResultsResponse? searchResults,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The table total retention in days, between 4 and 4383. Setting this property to -1 will default to retentionInDays.
  final int? totalRetentionInDays,

  /// True - Value originates from retention in days, False - Customer specific.
  final bool? totalRetentionInDaysAsDefault,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveRetentionInDays': ?archiveRetentionInDays,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'lastPlanModifiedDate': ?lastPlanModifiedDate,
      'name': ?name,
      'plan': ?plan,
      'protectionLevel': ?protectionLevel,
      'provisioningState': ?provisioningState,
      'restoredLogs': ?restoredLogs?.toMap(),
      'resultStatistics': ?resultStatistics?.toMap(),
      'retentionInDays': ?retentionInDays,
      'retentionInDaysAsDefault': ?retentionInDaysAsDefault,
      'schema': ?schema?.toMap(),
      'searchResults': ?searchResults?.toMap(),
      'systemData': ?systemData?.toMap(),
      'totalRetentionInDays': ?totalRetentionInDays,
      'totalRetentionInDaysAsDefault': ?totalRetentionInDaysAsDefault,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveRetentionInDays: pulumi.decodeOptional(
        map['archiveRetentionInDays'],
        pulumi.decodeInt,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastPlanModifiedDate: pulumi.decodeOptional(
        map['lastPlanModifiedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptional(map['plan'], pulumi.decodeString),
      protectionLevel: pulumi.decodeOptional(
        map['protectionLevel'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restoredLogs: pulumi.decodeNullableObject(
        map['restoredLogs'],
        RestoredLogsResponse.fromMap,
      ),
      resultStatistics: pulumi.decodeNullableObject(
        map['resultStatistics'],
        ResultStatisticsResponse.fromMap,
      ),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      retentionInDaysAsDefault: pulumi.decodeOptional(
        map['retentionInDaysAsDefault'],
        pulumi.decodeBool,
      ),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        SchemaResponse.fromMap,
      ),
      searchResults: pulumi.decodeNullableObject(
        map['searchResults'],
        SearchResultsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      totalRetentionInDays: pulumi.decodeOptional(
        map['totalRetentionInDays'],
        pulumi.decodeInt,
      ),
      totalRetentionInDaysAsDefault: pulumi.decodeOptional(
        map['totalRetentionInDaysAsDefault'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
