// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'script_stack_frame_response.dart';

class const ScriptStatisticsResponse({
  /// Whether this child job was a statement or expression.
  required final pulumi.Input<String> evaluationKind,

  /// Stack trace showing the line/column/procedure name of each frame on the stack at the point where the current evaluation happened. The leaf frame is first, the primary script is last. Never empty.
  required final pulumi.Input<List<ScriptStackFrameResponse>> stackFrames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationKind': evaluationKind,
      'stackFrames':
          pulumi.Input.mapInputValue<
            List<ScriptStackFrameResponse>,
            List<Map<String, dynamic>>
          >(
            stackFrames,
            (value) =>
                pulumi.Input.encodeList<
                  ScriptStackFrameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationKind: pulumi.decodeInput(
        map['evaluationKind'],
        pulumi.decodeString,
      ),
      stackFrames: pulumi.decodeInput(
        map['stackFrames'],
        (value) =>
            pulumi.decodeObjectList(value, ScriptStackFrameResponse.fromMap),
      ),
    );
  }
}
