// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// storage resource of type Azure Storage Account.
class const StorageAccount({
  /// The account key of the Azure Storage Account.
  required final pulumi.Input<String> accountKey,

  /// The account name of the Azure Storage Account.
  required final pulumi.Input<String> accountName,

  /// The type of the storage.
  /// Expected value is 'StorageAccount'.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': accountKey,
      'accountName': accountName,
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeInput(map['accountKey'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
