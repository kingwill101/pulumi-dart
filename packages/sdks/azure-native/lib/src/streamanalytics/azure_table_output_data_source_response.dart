// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an Azure Table output data source.
class const AzureTableOutputDataSourceResponse({
  /// The account key for the Azure Storage account. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? accountKey,

  /// The name of the Azure Storage account. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? accountName,

  /// The number of rows to write to the Azure Table at a time.
  final pulumi.Input<int?>? batchSize,

  /// If specified, each item in the array is the name of a column to remove (if present) from output event entities.
  final pulumi.Input<List<String>?>? columnsToRemove,

  /// This element indicates the name of a column from the SELECT statement in the query that will be used as the partition key for the Azure Table. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? partitionKey,

  /// This element indicates the name of a column from the SELECT statement in the query that will be used as the row key for the Azure Table. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? rowKey,

  /// The name of the Azure Table. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? table,

  /// Indicates the type of data source output will be written to. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Microsoft.Storage/Table'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': ?accountName,
      'batchSize': ?batchSize,
      'columnsToRemove': ?columnsToRemove,
      'partitionKey': ?partitionKey,
      'rowKey': ?rowKey,
      'table': ?table,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      columnsToRemove: pulumi.decodeOptionalInput(
        map['columnsToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      rowKey: pulumi.decodeOptionalInput(map['rowKey'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
