// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResolverRuleTargetIp({
  /// One IPv4 address that you want to forward DNS queries to.
  final pulumi.Input<String?>? ip,

  /// One IPv6 address that you want to forward DNS queries to.
  final pulumi.Input<String?>? ipv6,

  /// Port at `ip` that you want to forward DNS queries to. Default value is `53`.
  final pulumi.Input<int?>? port,

  /// Protocol for the resolver endpoint. Valid values can be found in the [AWS documentation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_TargetAddress.html). Default value is `Do53`.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ?ip,
      'ipv6': ?ipv6,
      'port': ?port,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
