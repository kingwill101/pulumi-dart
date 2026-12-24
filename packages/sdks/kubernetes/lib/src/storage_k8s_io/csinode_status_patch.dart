// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_health_patch.dart';

/// CSINodeStatus contains health and status information for storage on a node.
class const CSINodeStatusPatch({
  /// storageHealth contains backend health reports for CSI drivers registered on the node.
  final pulumi.Input<List<StorageHealthPatch>?>? storageHealth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageHealth':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageHealthPatch>,
            List<Map<String, dynamic>>
          >(
            storageHealth,
            (value) =>
                pulumi.Input.encodeList<
                  StorageHealthPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageHealth: pulumi.decodeOptionalInput(
        map['storageHealth'],
        (value) => pulumi.decodeObjectList(value, StorageHealthPatch.fromMap),
      ),
    );
  }
}
