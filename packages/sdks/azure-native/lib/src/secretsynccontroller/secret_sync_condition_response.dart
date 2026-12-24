// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A condition represents the status of the secret create and update processes.
class const SecretSyncConditionResponse({
  /// LastTransitionTime is the last time the condition transitioned from one status to another. This should be when the underlying condition changed. If that is not known, then using the time when the API field changed is acceptable.
  required final pulumi.Input<String> lastTransitionTime,

  /// Message is a human readable message indicating details about the transition. This may be an empty string.
  required final pulumi.Input<String> message,

  /// ObservedGeneration represents the .metadata.generation that the condition was set based upon. For instance, if .metadata.generation is currently 12, but the .status.conditions[x].observedGeneration is 9, the condition is out of date with respect to the current state of the instance.
  required final pulumi.Input<double> observedGeneration,

  /// Reason contains a programmatic identifier indicating the reason for the condition's last transition. Producers of specific condition types may define expected values and meanings for this field, and whether the values are considered a guaranteed API. The value should be a CamelCase string. This field may not be empty.
  required final pulumi.Input<String> reason,

  /// Status of the condition, one of True, False, Unknown.
  required final pulumi.Input<String> status,

  /// Type of condition in CamelCase or in foo.example.com/CamelCase. Many .condition.type values are consistent across resources like Available, but because arbitrary conditions can be useful (see .node.status.conditions), the ability to de-conflict is important. The regex it matches is (dns1123SubdomainFmt/)?(qualifiedNameFmt)
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': lastTransitionTime,
      'message': message,
      'observedGeneration': observedGeneration,
      'reason': reason,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      observedGeneration: pulumi.decodeInput(
        map['observedGeneration'],
        pulumi.decodeNumber,
      ),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
