// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TableEntity resources.
class const TableEntityState({
  /// A map of key/value pairs that describe the entity to be inserted/merged in to the storage table.
  final pulumi.Input<Map<String, String>?>? entity,

  /// The key for the partition where the entity will be inserted/merged. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? partitionKey,

  /// The key for the row where the entity will be inserted/merged. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? rowKey,

  /// The Storage Share ID in which this file will be placed into.
  final pulumi.Input<String?>? storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entity': ?entity,
      'partitionKey': ?partitionKey,
      'rowKey': ?rowKey,
      'storageTableId': ?storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeOptionalInput(
        map['entity'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      rowKey: pulumi.decodeOptionalInput(map['rowKey'], pulumi.decodeString),
      storageTableId: pulumi.decodeOptionalInput(
        map['storageTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
