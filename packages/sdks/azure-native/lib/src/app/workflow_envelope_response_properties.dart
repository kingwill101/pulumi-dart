// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_health_response.dart';

/// Additional workflow properties.
class const WorkflowEnvelopeResponseProperties({
  /// Gets or sets the files.
  final pulumi.Input<dynamic>? files,

  /// Gets or sets the state of the workflow.
  final pulumi.Input<String?>? flowState,

  /// Gets or sets workflow health.
  final pulumi.Input<WorkflowHealthResponse?>? health,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files': ?files,
      'flowState': ?flowState,
      'health':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowHealthResponse,
            Map<String, dynamic>
          >(health, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(map['files'], (value) => value),
      flowState: pulumi.decodeOptionalInput(
        map['flowState'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptionalObjectInput(
        map['health'],
        WorkflowHealthResponse.fromMap,
      ),
    );
  }
}
