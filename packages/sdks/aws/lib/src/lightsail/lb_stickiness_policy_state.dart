// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LbStickinessPolicy resources.
class const LbStickinessPolicyState({
  /// Cookie duration in seconds. This determines the length of the session stickiness.
  final pulumi.Input<int?>? cookieDuration,

  /// Whether to enable session stickiness for the load balancer.
  final pulumi.Input<bool?>? enabled,

  /// Name of the load balancer to which you want to enable session stickiness.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? lbName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieDuration': ?cookieDuration,
      'enabled': ?enabled,
      'lbName': ?lbName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieDuration: pulumi.decodeOptionalInput(
        map['cookieDuration'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      lbName: pulumi.decodeOptionalInput(map['lbName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
