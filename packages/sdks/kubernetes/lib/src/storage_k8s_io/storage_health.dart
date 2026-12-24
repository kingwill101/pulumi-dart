// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_health_condition.dart';

/// StorageHealth contains storage backend health reported by a CSI driver on a node.
class const StorageHealth({
  /// healthConditions are the adverse storage backend conditions reported by the CSI driver. At most 16 conditions may be reported.
  final pulumi.Input<List<StorageHealthCondition>?>? healthConditions,

  /// name is the CSI driver name, matching CSINodeDriver.name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageHealthCondition>,
            List<Map<String, dynamic>>
          >(
            healthConditions,
            (value) =>
                pulumi.Input.encodeList<
                  StorageHealthCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthConditions: pulumi.decodeOptionalInput(
        map['healthConditions'],
        (value) =>
            pulumi.decodeObjectList(value, StorageHealthCondition.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
