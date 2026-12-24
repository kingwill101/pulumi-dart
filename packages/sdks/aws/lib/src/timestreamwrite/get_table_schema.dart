// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_schema_composite_partition_key.dart';

class const GetTableSchema({
  /// Object containing the attributes to describe a composite partition key for the table.
  required final pulumi.Input<List<GetTableSchemaCompositePartitionKey>>
  compositePartitionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compositePartitionKeys':
          pulumi.Input.mapInputValue<
            List<GetTableSchemaCompositePartitionKey>,
            List<Map<String, dynamic>>
          >(
            compositePartitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableSchemaCompositePartitionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compositePartitionKeys: pulumi.decodeInput(
        map['compositePartitionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableSchemaCompositePartitionKey.fromMap,
        ),
      ),
    );
  }
}
