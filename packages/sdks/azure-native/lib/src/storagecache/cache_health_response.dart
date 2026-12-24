// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response.dart';

/// An indication of cache health. Gives more information about health than just that related to provisioning.
class const CacheHealthResponse({
  /// Outstanding conditions that need to be investigated and resolved.
  required final pulumi.Input<List<ConditionResponse>> conditions,

  /// List of cache health states. Down is when the cluster is not responding.  Degraded is when its functioning but has some alerts. Transitioning when it is creating or deleting. Unknown will be returned in old api versions when a new value is added in future versions. WaitingForKey is when the create is waiting for the system assigned identity to be given access to the encryption key in the encryption settings.
  final pulumi.Input<String?>? state,

  /// Describes explanation of state.
  final pulumi.Input<String?>? statusDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'statusDescription': ?statusDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ConditionResponse.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      statusDescription: pulumi.decodeOptionalInput(
        map['statusDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
