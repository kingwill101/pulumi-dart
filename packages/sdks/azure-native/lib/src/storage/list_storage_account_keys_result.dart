// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account_key_response.dart';

/// Result data returned by listStorageAccountKeys.
class const ListStorageAccountKeysResult({
  /// Gets the list of storage account keys and their properties for the specified storage account.
  final List<StorageAccountKeyResponse>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StorageAccountKeyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) =>
            pulumi.decodeObjectList(value, StorageAccountKeyResponse.fromMap),
      ),
    );
  }
}
