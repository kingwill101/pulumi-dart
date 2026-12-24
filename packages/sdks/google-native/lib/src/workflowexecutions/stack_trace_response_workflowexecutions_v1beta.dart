// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_trace_element_response_workflowexecutions_v1beta.dart';

/// A collection of stack elements (frames) where an error occurred.
class const StackTraceResponseWorkflowexecutionsV1beta({
  /// An array of stack elements.
  required final pulumi.Input<
    List<StackTraceElementResponseWorkflowexecutionsV1beta>
  >
  elements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elements':
          pulumi.Input.mapInputValue<
            List<StackTraceElementResponseWorkflowexecutionsV1beta>,
            List<Map<String, dynamic>>
          >(
            elements,
            (value) =>
                pulumi.Input.encodeList<
                  StackTraceElementResponseWorkflowexecutionsV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elements: pulumi.decodeInput(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          StackTraceElementResponseWorkflowexecutionsV1beta.fromMap,
        ),
      ),
    );
  }
}
