// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_created_storage_account.dart';

/// Details of storage account to be used for the Registry
class const StorageAccountDetails({
  /// Details of system created storage account to be used for the registry
  final pulumi.Input<SystemCreatedStorageAccount?>? systemCreatedStorageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemCreatedStorageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            SystemCreatedStorageAccount,
            Map<String, dynamic>
          >(systemCreatedStorageAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemCreatedStorageAccount: pulumi.decodeOptionalObjectInput(
        map['systemCreatedStorageAccount'],
        SystemCreatedStorageAccount.fromMap,
      ),
    );
  }
}
