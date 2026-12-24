// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement.dart';

/// {@template pulumi_mailmanager_traffic_policy_traffic_policy_args_doc}
/// The set of arguments for TrafficPolicy.
/// {@endtemplate}
/// {@macro pulumi_mailmanager_traffic_policy_traffic_policy_args_doc}
class const TrafficPolicyArgs({
  /// Default action for traffic that does not match any policy statement. Valid values are `ALLOW` and `DENY`.
  required final pulumi.Input<String> defaultAction,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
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
    );
  }
}
