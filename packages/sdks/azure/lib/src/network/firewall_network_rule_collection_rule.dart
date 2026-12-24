// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallNetworkRuleCollectionRule({
  /// Specifies a description for the rule.
  final pulumi.Input<String?>? description,

  /// Either a list of destination IP addresses and/or IP ranges, or a list of destination [Service Tags](https://docs.microsoft.com/azure/virtual-network/service-tags-overview#available-service-tags).
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// A list of destination FQDNS for the rule.
  ///
  /// &gt; **Note:** [You must enable DNS Proxy to use FQDNs in your network rules](https://docs.microsoft.com/azure/firewall/fqdn-filtering-network-rules).
  ///
  /// &gt; **Note:** At least one of `destinationAddresses`, `destinationIpGroups` and `destinationFqdns` must be specified for a rule.
  final pulumi.Input<List<String>?>? destinationFqdns,

  /// A list of destination IP Group IDs for the rule.
  final pulumi.Input<List<String>?>? destinationIpGroups,

  /// A list of destination ports.
  required final pulumi.Input<List<String>> destinationPorts,

  /// Specifies the name of the rule.
  required final pulumi.Input<String> name,

  /// A list of protocols. Possible values are `Any`, `ICMP`, `TCP` and `UDP`.
  required final pulumi.Input<List<String>> protocols,

  /// A list of source IP addresses and/or IP ranges.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// A list of IP Group IDs for the rule.
  ///
  /// &gt; **Note:** At least one of `sourceAddresses` and `sourceIpGroups` must be specified for a rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationFqdns': ?destinationFqdns,
      'destinationIpGroups': ?destinationIpGroups,
      'destinationPorts': destinationPorts,
      'name': name,
      'protocols': protocols,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationFqdns: pulumi.decodeOptionalInput(
        map['destinationFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationIpGroups: pulumi.decodeOptionalInput(
        map['destinationIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPorts: pulumi.decodeInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpGroups: pulumi.decodeOptionalInput(
        map['sourceIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
