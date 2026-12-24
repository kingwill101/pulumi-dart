// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_table_entity_get_table_entity_args_doc}
/// Arguments for getTableEntity.
/// {@endtemplate}
/// {@macro pulumi_storage_get_table_entity_get_table_entity_args_doc}
class const GetTableEntityArgs({
  /// The key for the partition where the entity will be retrieved.
  required final pulumi.Input<String> partitionKey,

  /// The key for the row where the entity will be retrieved.
  required final pulumi.Input<String> rowKey,

  /// The Storage Table ID where the entity exists.
  required final pulumi.Input<String> storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionKey': partitionKey,
      'rowKey': rowKey,
      'storageTableId': storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKey: pulumi.decodeInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      rowKey: pulumi.decodeInput(map['rowKey'], pulumi.decodeString),
      storageTableId: pulumi.decodeInput(
        map['storageTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
