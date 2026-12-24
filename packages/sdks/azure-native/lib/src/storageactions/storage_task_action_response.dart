// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'else_condition_response.dart';
import 'if_condition_response.dart';

/// The storage task action represents conditional statements and operations to be performed on target objects.
class const StorageTaskActionResponse({
  /// The else block of storage task operation
  final pulumi.Input<ElseConditionResponse?>? else_,

  /// The if block of storage task operation
  required final pulumi.Input<IfConditionResponse> if_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'else':
          ?pulumi.Input.mapOptionalInputValue<
            ElseConditionResponse,
            Map<String, dynamic>
          >(else_, (value) => value.toMap()),
      'if':
          pulumi.Input.mapInputValue<IfConditionResponse, Map<String, dynamic>>(
            if_,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      else_: pulumi.decodeOptionalObjectInput(
        map['else'],
        ElseConditionResponse.fromMap,
      ),
      if_: pulumi.decodeObjectInput(map['if'], IfConditionResponse.fromMap),
    );
  }
}
