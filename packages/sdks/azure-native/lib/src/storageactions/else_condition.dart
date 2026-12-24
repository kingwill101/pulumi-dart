// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_task_operation.dart';

/// The else block of storage task operation
class const ElseCondition({
  /// List of operations to execute in the else block
  required final pulumi.Input<List<StorageTaskOperation>> operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operations':
          pulumi.Input.mapInputValue<
            List<StorageTaskOperation>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  StorageTaskOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(value, StorageTaskOperation.fromMap),
      ),
    );
  }
}
