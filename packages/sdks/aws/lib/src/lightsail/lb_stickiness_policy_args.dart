// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_lb_stickiness_policy_lb_stickiness_policy_args_doc}
/// The set of arguments for LbStickinessPolicy.
/// {@endtemplate}
/// {@macro pulumi_lightsail_lb_stickiness_policy_lb_stickiness_policy_args_doc}
class const LbStickinessPolicyArgs({
  /// Cookie duration in seconds. This determines the length of the session stickiness.
  required final pulumi.Input<int> cookieDuration,

  /// Whether to enable session stickiness for the load balancer.
  required final pulumi.Input<bool> enabled,

  /// Name of the load balancer to which you want to enable session stickiness.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> lbName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieDuration': cookieDuration,
      'enabled': enabled,
      'lbName': lbName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieDuration: pulumi.decodeInput(
        map['cookieDuration'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      lbName: pulumi.decodeInput(map['lbName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
