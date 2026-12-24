// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_output_table_output_table_args_doc}
/// The set of arguments for OutputTable.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_table_output_table_args_doc}
class const OutputTableArgs({
  /// The number of records for a batch operation. Must be between `1` and `100`.
  required final pulumi.Input<int> batchSize,

  /// A list of the column names to be removed from output event entities.
  final pulumi.Input<List<String>?>? columnsToRemoves,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the output column that contains the partition key.
  required final pulumi.Input<String> partitionKey,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the output column that contains the row key.
  required final pulumi.Input<String> rowKey,

  /// The Access Key which should be used to connect to this Storage Account.
  required final pulumi.Input<String> storageAccountKey,

  /// The name of the Storage Account.
  required final pulumi.Input<String> storageAccountName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,

  /// The name of the table where the stream should be output to.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': batchSize,
      'columnsToRemoves': ?columnsToRemoves,
      'name': ?name,
      'partitionKey': partitionKey,
      'resourceGroupName': resourceGroupName,
      'rowKey': rowKey,
      'storageAccountKey': storageAccountKey,
      'storageAccountName': storageAccountName,
      'streamAnalyticsJobName': streamAnalyticsJobName,
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeInput(map['batchSize'], pulumi.decodeInt),
      columnsToRemoves: pulumi.decodeOptionalInput(
        map['columnsToRemoves'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionKey: pulumi.decodeInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rowKey: pulumi.decodeInput(map['rowKey'], pulumi.decodeString),
      storageAccountKey: pulumi.decodeInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
