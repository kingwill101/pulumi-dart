// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSinkBigqueryOption({
  /// Whether [BigQuery's partition tables](https://cloud.google.com/bigquery/docs/partitioned-tables) are used.
  required final pulumi.Input<bool> usePartitionedTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'usePartitionedTables': usePartitionedTables};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usePartitionedTables: pulumi.decodeInput(
        map['usePartitionedTables'],
        pulumi.decodeBool,
      ),
    );
  }
}
