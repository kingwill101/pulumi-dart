// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement.dart';

/// Input properties used for looking up and filtering TrafficPolicy resources.
class const TrafficPolicyState({
  /// ARN of the traffic policy.
  final pulumi.Input<String?>? arn,

  /// Timestamp when the traffic policy was created.
  final pulumi.Input<String?>? createdTimestamp,

  /// Default action for traffic that does not match any policy statement. Valid values are `ALLOW` and `DENY`.
  final pulumi.Input<String?>? defaultAction,

  /// Timestamp when the traffic policy was last updated.
  final pulumi.Input<String?>? lastUpdatedTimestamp,

  /// Maximum message size, in bytes, allowed by the traffic policy.
  final pulumi.Input<int?>? maxMessageSizeBytes,

  /// Name of the traffic policy.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Traffic policy statements. See `policyStatement` Block below.
  final pulumi.Input<List<TrafficPolicyPolicyStatement>?>? policyStatements,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdTimestamp': ?createdTimestamp,
      'defaultAction': ?defaultAction,
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'maxMessageSizeBytes': ?maxMessageSizeBytes,
      'name': ?name,
      'policyStatements':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficPolicyPolicyStatement>,
            List<Map<String, dynamic>>
          >(
            policyStatements,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficPolicyPolicyStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      maxMessageSizeBytes: pulumi.decodeOptionalInput(
        map['maxMessageSizeBytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyStatements: pulumi.decodeOptionalInput(
        map['policyStatements'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficPolicyPolicyStatement.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
