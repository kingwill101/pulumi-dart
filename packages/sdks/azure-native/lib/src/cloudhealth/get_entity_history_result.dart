// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_state_transition_response.dart';

/// Result data returned by getEntityHistory.
class const GetEntityHistoryResult({
  /// Name of the entity
  final String? entityName,

  /// List of health state transitions
  final List<HealthStateTransitionResponse>? history,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityName': ?entityName,
      'history': ?switch (history) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HealthStateTransitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityName: pulumi.decodeOptional(map['entityName'], pulumi.decodeString),
      history: pulumi.decodeOptional(
        map['history'],
        (value) => pulumi.decodeObjectList(
          value,
          HealthStateTransitionResponse.fromMap,
        ),
      ),
    );
  }
}
