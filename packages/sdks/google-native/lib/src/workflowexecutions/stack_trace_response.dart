// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_trace_element_response.dart';

/// A collection of stack elements (frames) where an error occurred.
class const StackTraceResponse({
  /// An array of stack elements.
  required final pulumi.Input<List<StackTraceElementResponse>> elements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elements':
          pulumi.Input.mapInputValue<
            List<StackTraceElementResponse>,
            List<Map<String, dynamic>>
          >(
            elements,
            (value) =>
                pulumi.Input.encodeList<
                  StackTraceElementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elements: pulumi.decodeInput(
        map['elements'],
        (value) =>
            pulumi.decodeObjectList(value, StackTraceElementResponse.fromMap),
      ),
    );
  }
}
