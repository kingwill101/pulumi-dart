// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_table_entity_table_entity_args_doc}
/// The set of arguments for TableEntity.
/// {@endtemplate}
/// {@macro pulumi_storage_table_entity_table_entity_args_doc}
class const TableEntityArgs({
  /// A map of key/value pairs that describe the entity to be inserted/merged in to the storage table.
  required final pulumi.Input<Map<String, String>> entity,

  /// The key for the partition where the entity will be inserted/merged. Changing this forces a new resource to be created.
  required final pulumi.Input<String> partitionKey,

  /// The key for the row where the entity will be inserted/merged. Changing this forces a new resource to be created.
  required final pulumi.Input<String> rowKey,

  /// The Storage Share ID in which this file will be placed into.
  required final pulumi.Input<String> storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entity': entity,
      'partitionKey': partitionKey,
      'rowKey': rowKey,
      'storageTableId': storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeInput(
        map['entity'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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
