// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An access key for the storage account.
class const StorageAccountKeyResponse({
  /// Creation time of the key, in round trip date format.
  required final pulumi.Input<String> creationTime,

  /// Name of the key.
  required final pulumi.Input<String> keyName,

  /// Permissions for the key -- read-only or full permissions.
  required final pulumi.Input<String> permissions,

  /// Base 64-encoded value of the key.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'keyName': keyName,
      'permissions': permissions,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
