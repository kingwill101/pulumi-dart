// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_schema_composite_partition_key.dart';

class const TableSchema({
  /// Non-empty list of partition keys defining the attributes used to partition the table data. The order of the list determines the partition hierarchy. The name and type of each partition key as well as the partition key order cannot be changed after the table is created. However, the enforcement level of each partition key can be changed. See `compositePartitionKey` Block below for more details.
  final pulumi.Input<TableSchemaCompositePartitionKey?>? compositePartitionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compositePartitionKey':
          ?pulumi.Input.mapOptionalInputValue<
            TableSchemaCompositePartitionKey,
            Map<String, dynamic>
          >(compositePartitionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compositePartitionKey: pulumi.decodeOptionalObjectInput(
        map['compositePartitionKey'],
        TableSchemaCompositePartitionKey.fromMap,
      ),
    );
  }
}
