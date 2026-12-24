// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsFirewallsResultAttackMitigation({
  /// When enabled, automatically mitigate random-prefix attacks to protect upstream DNS servers
  required final pulumi.Input<bool> enabled,

  /// Only mitigate attacks when upstream servers seem unhealthy
  required final pulumi.Input<bool> onlyWhenUpstreamUnhealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'onlyWhenUpstreamUnhealthy': onlyWhenUpstreamUnhealthy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      onlyWhenUpstreamUnhealthy: pulumi.decodeInput(
        map['onlyWhenUpstreamUnhealthy'],
        pulumi.decodeBool,
      ),
    );
  }
}
