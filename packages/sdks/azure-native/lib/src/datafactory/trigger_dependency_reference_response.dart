// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_reference_response.dart';

/// Trigger referenced dependency.
class const TriggerDependencyReferenceResponse({
  /// Referenced trigger.
  required final pulumi.Input<TriggerReferenceResponse> referenceTrigger,

  /// The type of dependency reference.
  /// Expected value is 'TriggerDependencyReference'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceTrigger':
          pulumi.Input.mapInputValue<
            TriggerReferenceResponse,
            Map<String, dynamic>
          >(referenceTrigger, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceTrigger: pulumi.decodeObjectInput(
        map['referenceTrigger'],
        TriggerReferenceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
