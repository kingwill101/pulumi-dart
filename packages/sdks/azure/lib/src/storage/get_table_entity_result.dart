// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTableEntity.
class const GetTableEntityResult({
  /// A map of key/value pairs that describe the entity to be stored in the storage table.
  final Map<String, String>? entity,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? partitionKey,
  final String? rowKey,
  final String? storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entity': ?entity,
      'id': ?id,
      'partitionKey': ?partitionKey,
      'rowKey': ?rowKey,
      'storageTableId': ?storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeOptional(
        map['entity'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptional(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      rowKey: pulumi.decodeOptional(map['rowKey'], pulumi.decodeString),
      storageTableId: pulumi.decodeOptional(
        map['storageTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
