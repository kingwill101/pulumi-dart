// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_task_operation.dart';

/// The if block of storage task operation
class const IfCondition({
  /// Condition predicate to evaluate each object. See https://aka.ms/storagetaskconditions for valid properties and operators.
  required final pulumi.Input<String> condition,

  /// List of operations to execute when the condition predicate satisfies.
  required final pulumi.Input<List<StorageTaskOperation>> operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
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
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(value, StorageTaskOperation.fromMap),
      ),
    );
  }
}
