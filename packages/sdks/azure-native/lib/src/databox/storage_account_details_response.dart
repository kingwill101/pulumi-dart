// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for the storage account.
class StorageAccountDetailsResponse {
  /// Account Type of the data to be transferred.
  /// Expected value is 'StorageAccount'.
  final pulumi.Input<String> dataAccountType;

  /// Storage Account Resource Id.
  final pulumi.Input<String> storageAccountId;

  /// Creates a new [StorageAccountDetailsResponse].
  /// [dataAccountType] Account Type of the data to be transferred.
  /// [storageAccountId] Storage Account Resource Id.
  new({pulumi.Input<String>? dataAccountType, required this.storageAccountId})
    : dataAccountType =
          dataAccountType ?? pulumi.Input.fromValue('StorageAccount');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAccountType': dataAccountType,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAccountType: pulumi.decodeInput(
        map['dataAccountType'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
