// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elb_load_balancer_cookie_stickiness_policy_load_balancer_cookie_stickiness_policy_args_doc}
/// The set of arguments for LoadBalancerCookieStickinessPolicy.
/// {@endtemplate}
/// {@macro pulumi_elb_load_balancer_cookie_stickiness_policy_load_balancer_cookie_stickiness_policy_args_doc}
class const LoadBalancerCookieStickinessPolicyArgs({
  /// The time period after which
  /// the session cookie should be considered stale, expressed in seconds.
  final pulumi.Input<int?>? cookieExpirationPeriod,

  /// The load balancer port to which the policy
  /// should be applied. This must be an active listener on the load
  /// balancer.
  required final pulumi.Input<int> lbPort,

  /// The load balancer to which the policy
  /// should be attached.
  required final pulumi.Input<String> loadBalancer,

  /// The name of the stickiness policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieExpirationPeriod': ?cookieExpirationPeriod,
      'lbPort': lbPort,
      'loadBalancer': loadBalancer,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieExpirationPeriod: pulumi.decodeOptionalInput(
        map['cookieExpirationPeriod'],
        pulumi.decodeInt,
      ),
      lbPort: pulumi.decodeInput(map['lbPort'], pulumi.decodeInt),
      loadBalancer: pulumi.decodeInput(
        map['loadBalancer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
