// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_storage_box_subaccounts_get_storage_box_subaccounts_args_doc}
/// Arguments for getStorageBoxSubaccounts.
/// {@endtemplate}
/// {@macro pulumi_index_get_storage_box_subaccounts_get_storage_box_subaccounts_args_doc}
class const GetStorageBoxSubaccountsArgs({
  /// ID of the Storage Box.
  required final pulumi.Input<int> storageBoxId,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageBoxId': storageBoxId,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageBoxId: pulumi.decodeInput(map['storageBoxId'], pulumi.decodeInt),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
