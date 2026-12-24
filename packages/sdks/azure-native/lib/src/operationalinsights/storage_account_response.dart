// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a storage account connection.
class const StorageAccountResponse({
  /// The Azure Resource Manager ID of the storage account resource.
  required final pulumi.Input<String> id,

  /// The storage account key.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
