// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_boxes_storage_box.dart';

/// Result data returned by getStorageBoxes.
class const GetStorageBoxesResult({
  final List<GetStorageBoxesStorageBox>? storageBoxes,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageBoxes': ?switch (storageBoxes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStorageBoxesStorageBox,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageBoxes: pulumi.decodeOptional(
        map['storageBoxes'],
        (value) =>
            pulumi.decodeObjectList(value, GetStorageBoxesStorageBox.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
