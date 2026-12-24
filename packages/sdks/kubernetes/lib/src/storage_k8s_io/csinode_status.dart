// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_health.dart';

/// CSINodeStatus contains health and status information for storage on a node.
class const CSINodeStatus({
  /// storageHealth contains backend health reports for CSI drivers registered on the node.
  final pulumi.Input<List<StorageHealth>?>? storageHealth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageHealth':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageHealth>,
            List<Map<String, dynamic>>
          >(
            storageHealth,
            (value) =>
                pulumi.Input.encodeList<StorageHealth, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageHealth: pulumi.decodeOptionalInput(
        map['storageHealth'],
        (value) => pulumi.decodeObjectList(value, StorageHealth.fromMap),
      ),
    );
  }
}
