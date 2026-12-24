// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_created_storage_account_response.dart';

/// Details of storage account to be used for the Registry
class const StorageAccountDetailsResponse({
  /// Details of system created storage account to be used for the registry
  final pulumi.Input<SystemCreatedStorageAccountResponse?>?
  systemCreatedStorageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemCreatedStorageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            SystemCreatedStorageAccountResponse,
            Map<String, dynamic>
          >(systemCreatedStorageAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemCreatedStorageAccount: pulumi.decodeOptionalObjectInput(
        map['systemCreatedStorageAccount'],
        SystemCreatedStorageAccountResponse.fromMap,
      ),
    );
  }
}
