// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_task_operation_response.dart';

/// The else block of storage task operation
class const ElseConditionResponse({
  /// List of operations to execute in the else block
  required final pulumi.Input<List<StorageTaskOperationResponse>> operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operations':
          pulumi.Input.mapInputValue<
            List<StorageTaskOperationResponse>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  StorageTaskOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageTaskOperationResponse.fromMap,
        ),
      ),
    );
  }
}
