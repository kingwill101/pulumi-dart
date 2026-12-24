// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_arcregionswitch_get_route53_health_checks_get_route53_health_checks_args_doc}
/// Arguments for getRoute53HealthChecks.
/// {@endtemplate}
/// {@macro pulumi_arcregionswitch_get_route53_health_checks_get_route53_health_checks_args_doc}
class const GetRoute53HealthChecksArgs({
  /// ARN of the ARC Region Switch Plan.
  required final pulumi.Input<String> planArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'planArn': planArn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planArn: pulumi.decodeInput(map['planArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
