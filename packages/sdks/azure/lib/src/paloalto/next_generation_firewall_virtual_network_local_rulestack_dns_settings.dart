// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkLocalRulestackDnsSettings({
  final pulumi.Input<List<String>?>? azureDnsServers,

  /// Specifies a list of DNS servers to use. Conflicts with `dns_settings[0].use_azure_dns`.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Should the Firewall use Azure Supplied DNS servers. Conflicts with `dns_settings[0].dns_servers`. Defaults to `false`.
  final pulumi.Input<bool?>? useAzureDns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDnsServers': ?azureDnsServers,
      'dnsServers': ?dnsServers,
      'useAzureDns': ?useAzureDns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDnsServers: pulumi.decodeOptionalInput(
        map['azureDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useAzureDns: pulumi.decodeOptionalInput(
        map['useAzureDns'],
        pulumi.decodeBool,
      ),
    );
  }
}
