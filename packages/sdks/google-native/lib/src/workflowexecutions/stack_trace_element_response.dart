// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'position_response.dart';

/// A single stack element (frame) where an error occurred.
class const StackTraceElementResponse({
  /// The source position information of the stack trace element.
  required final pulumi.Input<PositionResponse> position,

  /// The routine where the error occurred.
  required final pulumi.Input<String> routine,

  /// The step the error occurred at.
  required final pulumi.Input<String> step,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'position':
          pulumi.Input.mapInputValue<PositionResponse, Map<String, dynamic>>(
            position,
            (value) => value.toMap(),
          ),
      'routine': routine,
      'step': step,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      position: pulumi.decodeObjectInput(
        map['position'],
        PositionResponse.fromMap,
      ),
      routine: pulumi.decodeInput(map['routine'], pulumi.decodeString),
      step: pulumi.decodeInput(map['step'], pulumi.decodeString),
    );
  }
}
