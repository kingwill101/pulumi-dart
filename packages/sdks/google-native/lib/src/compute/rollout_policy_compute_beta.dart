// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rollout policy configuration.
class const RolloutPolicyComputeBeta({
  /// An optional RFC3339 timestamp on or after which the update is considered rolled out to any zone that is not explicitly stated.
  final pulumi.Input<String?>? defaultRolloutTime,

  /// Location based rollout policies to apply to the resource. Currently only zone names are supported and must be represented as valid URLs, like: zones/us-central1-a. The value expects an RFC3339 timestamp on or after which the update is considered rolled out to the specified location.
  final pulumi.Input<Map<String, String>?>? locationRolloutPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRolloutTime': ?defaultRolloutTime,
      'locationRolloutPolicies': ?locationRolloutPolicies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRolloutTime: pulumi.decodeOptionalInput(
        map['defaultRolloutTime'],
        pulumi.decodeString,
      ),
      locationRolloutPolicies: pulumi.decodeOptionalInput(
        map['locationRolloutPolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
