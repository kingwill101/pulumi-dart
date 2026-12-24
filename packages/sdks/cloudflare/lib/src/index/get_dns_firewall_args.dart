// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dns_firewall_get_dns_firewall_args_doc}
/// Arguments for getDnsFirewall.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_firewall_get_dns_firewall_args_doc}
class const GetDnsFirewallArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Identifier.
  required final pulumi.Input<String> dnsFirewallId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'dnsFirewallId': dnsFirewallId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      dnsFirewallId: pulumi.decodeInput(
        map['dnsFirewallId'],
        pulumi.decodeString,
      ),
    );
  }
}
