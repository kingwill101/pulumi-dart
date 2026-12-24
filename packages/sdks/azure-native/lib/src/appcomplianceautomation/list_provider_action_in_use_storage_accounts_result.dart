// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_info_response.dart';

/// Result data returned by listProviderActionInUseStorageAccounts.
class const ListProviderActionInUseStorageAccountsResult({
  /// The storage account list which in use in related reports.
  final List<StorageInfoResponse>? storageAccountList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageAccountList': ?switch (storageAccountList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StorageInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountList: pulumi.decodeOptional(
        map['storageAccountList'],
        (value) => pulumi.decodeObjectList(value, StorageInfoResponse.fromMap),
      ),
    );
  }
}
