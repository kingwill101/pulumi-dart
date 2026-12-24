// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_response.dart';

/// An error encountered when attempting to compile a Dataform project.
class const CompilationErrorResponse({
  /// The identifier of the action where this error occurred, if available.
  required final pulumi.Input<TargetResponse> actionTarget,

  /// The error's top level message.
  required final pulumi.Input<String> message,

  /// The path of the file where this error occurred, if available, relative to the project root.
  required final pulumi.Input<String> path,

  /// The error's full stack trace.
  required final pulumi.Input<String> stack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionTarget':
          pulumi.Input.mapInputValue<TargetResponse, Map<String, dynamic>>(
            actionTarget,
            (value) => value.toMap(),
          ),
      'message': message,
      'path': path,
      'stack': stack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionTarget: pulumi.decodeObjectInput(
        map['actionTarget'],
        TargetResponse.fromMap,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
    );
  }
}
