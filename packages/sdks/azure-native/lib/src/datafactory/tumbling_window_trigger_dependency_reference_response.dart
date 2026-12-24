// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_reference_response.dart';

/// Referenced tumbling window trigger dependency.
class const TumblingWindowTriggerDependencyReferenceResponse({
  /// Timespan applied to the start time of a tumbling window when evaluating dependency.
  final pulumi.Input<String?>? offset,

  /// Referenced trigger.
  required final pulumi.Input<TriggerReferenceResponse> referenceTrigger,

  /// The size of the window when evaluating the dependency. If undefined the frequency of the tumbling window will be used.
  final pulumi.Input<String?>? size,

  /// The type of dependency reference.
  /// Expected value is 'TumblingWindowTriggerDependencyReference'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offset': ?offset,
      'referenceTrigger':
          pulumi.Input.mapInputValue<
            TriggerReferenceResponse,
            Map<String, dynamic>
          >(referenceTrigger, (value) => value.toMap()),
      'size': ?size,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeString),
      referenceTrigger: pulumi.decodeObjectInput(
        map['referenceTrigger'],
        TriggerReferenceResponse.fromMap,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
