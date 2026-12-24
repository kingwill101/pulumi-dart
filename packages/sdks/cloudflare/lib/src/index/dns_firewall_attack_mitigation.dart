// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DnsFirewallAttackMitigation({
  /// When enabled, automatically mitigate random-prefix attacks to protect upstream DNS servers
  final pulumi.Input<bool?>? enabled,

  /// Only mitigate attacks when upstream servers seem unhealthy
  final pulumi.Input<bool?>? onlyWhenUpstreamUnhealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'onlyWhenUpstreamUnhealthy': ?onlyWhenUpstreamUnhealthy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      onlyWhenUpstreamUnhealthy: pulumi.decodeOptionalInput(
        map['onlyWhenUpstreamUnhealthy'],
        pulumi.decodeBool,
      ),
    );
  }
}
