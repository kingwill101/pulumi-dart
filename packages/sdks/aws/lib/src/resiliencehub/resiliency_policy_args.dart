// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resiliency_policy_policy.dart';
import 'resiliency_policy_timeouts.dart';

/// {@template pulumi_resiliencehub_resiliency_policy_resiliency_policy_args_doc}
/// The set of arguments for ResiliencyPolicy.
/// {@endtemplate}
/// {@macro pulumi_resiliencehub_resiliency_policy_resiliency_policy_args_doc}
class const ResiliencyPolicyArgs({
  /// Data Location Constraint of the Policy.
  /// Valid values are `AnyLocation`, `SameContinent`, and `SameCountry`.
  final pulumi.Input<String?>? dataLocationConstraint,

  /// Description of Resiliency Policy.
  final pulumi.Input<String?>? description,

  /// Name of Resiliency Policy.
  /// Must be between 2 and 60 characters long.
  /// Must start with an alphanumeric character and contain alphanumeric characters, underscores, or hyphens.
  final pulumi.Input<String?>? name,

  /// The type of resiliency policy to be created, including the recovery time objective (RTO) and recovery point objective (RPO) in seconds. See `policy`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ResiliencyPolicyPolicy?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resiliency Policy Tier.
  /// Valid values are `MissionCritical`, `Critical`, `Important`, `CoreServices`, `NonCritical`, and `NotApplicable`.
  required final pulumi.Input<String> tier,
  final pulumi.Input<ResiliencyPolicyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLocationConstraint': ?dataLocationConstraint,
      'description': ?description,
      'name': ?name,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tier': tier,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLocationConstraint: pulumi.decodeOptionalInput(
        map['dataLocationConstraint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ResiliencyPolicyPolicy.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ResiliencyPolicyTimeouts.fromMap,
      ),
    );
  }
}
