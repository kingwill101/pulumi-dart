// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_items_item_compute_v1.dart';

/// A metadata key/value entry.
class const MetadataComputeV1({
  /// Array of key/value pairs. The total size of all keys and values must be less than 512 KB.
  final pulumi.Input<List<MetadataItemsItemComputeV1>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetadataItemsItemComputeV1>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataItemsItemComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) =>
            pulumi.decodeObjectList(value, MetadataItemsItemComputeV1.fromMap),
      ),
    );
  }
}
