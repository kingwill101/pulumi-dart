// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_execution_response.dart';

/// Generic tool step to be used for binaries we do not explicitly support. For example: running cp to copy artifacts from one location to another.
class const ToolExecutionStepResponse({
  /// A Tool execution. - In response: present if set by create/update request - In create/update request: optional
  required final pulumi.Input<ToolExecutionResponse> toolExecution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'toolExecution':
          pulumi.Input.mapInputValue<
            ToolExecutionResponse,
            Map<String, dynamic>
          >(toolExecution, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolExecution: pulumi.decodeObjectInput(
        map['toolExecution'],
        ToolExecutionResponse.fromMap,
      ),
    );
  }
}
