// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'else_condition.dart';
import 'if_condition.dart';

/// The storage task action represents conditional statements and operations to be performed on target objects.
class const StorageTaskAction({
  /// The else block of storage task operation
  final pulumi.Input<ElseCondition?>? else_,

  /// The if block of storage task operation
  required final pulumi.Input<IfCondition> if_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'else':
          ?pulumi.Input.mapOptionalInputValue<
            ElseCondition,
            Map<String, dynamic>
          >(else_, (value) => value.toMap()),
      'if': pulumi.Input.mapInputValue<IfCondition, Map<String, dynamic>>(
        if_,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      else_: pulumi.decodeOptionalObjectInput(
        map['else'],
        ElseCondition.fromMap,
      ),
      if_: pulumi.decodeObjectInput(map['if'], IfCondition.fromMap),
    );
  }
}
