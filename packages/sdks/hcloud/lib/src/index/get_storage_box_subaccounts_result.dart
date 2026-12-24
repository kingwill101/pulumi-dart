// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_subaccounts_subaccount.dart';

/// Result data returned by getStorageBoxSubaccounts.
class const GetStorageBoxSubaccountsResult({
  /// ID of the Storage Box.
  final int? storageBoxId,
  final List<GetStorageBoxSubaccountsSubaccount>? subaccounts,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageBoxId': ?storageBoxId,
      'subaccounts': ?switch (subaccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStorageBoxSubaccountsSubaccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageBoxId: pulumi.decodeOptional(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
      subaccounts: pulumi.decodeOptional(
        map['subaccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStorageBoxSubaccountsSubaccount.fromMap,
        ),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
