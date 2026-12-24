// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AppCookieStickinessPolicy resources.
class const AppCookieStickinessPolicyState({
  /// Application cookie whose lifetime the ELB's cookie should follow.
  final pulumi.Input<String?>? cookieName,

  /// Load balancer port to which the policy should be applied. This must be an active listener on the load balancer.
  final pulumi.Input<int?>? lbPort,

  /// Name of load balancer to which the policy should be attached.
  final pulumi.Input<String?>? loadBalancer,

  /// Name of the stickiness policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieName': ?cookieName,
      'lbPort': ?lbPort,
      'loadBalancer': ?loadBalancer,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieName: pulumi.decodeOptionalInput(
        map['cookieName'],
        pulumi.decodeString,
      ),
      lbPort: pulumi.decodeOptionalInput(map['lbPort'], pulumi.decodeInt),
      loadBalancer: pulumi.decodeOptionalInput(
        map['loadBalancer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
