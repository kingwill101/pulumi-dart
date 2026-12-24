// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account_response.dart';

/// The storage profile.
class const StorageProfileResponse({
  /// The list of storage accounts in the cluster.
  final pulumi.Input<List<StorageAccountResponse>?>? storageaccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageaccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageAccountResponse>,
            List<Map<String, dynamic>>
          >(
            storageaccounts,
            (value) =>
                pulumi.Input.encodeList<
                  StorageAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageaccounts: pulumi.decodeOptionalInput(
        map['storageaccounts'],
        (value) =>
            pulumi.decodeObjectList(value, StorageAccountResponse.fromMap),
      ),
    );
  }
}
