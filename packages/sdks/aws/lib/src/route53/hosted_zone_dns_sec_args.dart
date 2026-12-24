// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_hosted_zone_dns_sec_hosted_zone_dns_sec_args_doc}
/// The set of arguments for HostedZoneDnsSec.
/// {@endtemplate}
/// {@macro pulumi_route53_hosted_zone_dns_sec_hosted_zone_dns_sec_args_doc}
class const HostedZoneDnsSecArgs({
  /// Identifier of the Route 53 Hosted Zone.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> hostedZoneId,

  /// Hosted Zone signing status. Valid values: `SIGNING`, `NOT_SIGNING`. Defaults to `SIGNING`.
  final pulumi.Input<String?>? signingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostedZoneId': hostedZoneId,
      'signingStatus': ?signingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      signingStatus: pulumi.decodeOptionalInput(
        map['signingStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
