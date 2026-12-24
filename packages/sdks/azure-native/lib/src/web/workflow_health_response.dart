// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_entity_response.dart';

/// Represents the workflow health.
class const WorkflowHealthResponse({
  /// Gets or sets the workflow error.
  final pulumi.Input<ErrorEntityResponse?>? error,

  /// Gets or sets the workflow health state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorEntityResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorEntityResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
