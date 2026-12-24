// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallNatRuleCollectionRule({
  /// Specifies a description for the rule.
  final pulumi.Input<String?>? description,

  /// A list of destination IP addresses and/or IP ranges.
  required final pulumi.Input<List<String>> destinationAddresses,

  /// A list of destination ports.
  required final pulumi.Input<List<String>> destinationPorts,

  /// Specifies the name of the rule.
  required final pulumi.Input<String> name,

  /// A list of protocols. Possible values are `Any`, `ICMP`, `TCP` and `UDP`. If `action` is `Dnat`, protocols can only be `TCP` and `UDP`.
  required final pulumi.Input<List<String>> protocols,

  /// A list of source IP addresses and/or IP ranges.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// A list of source IP Group IDs for the rule.
  ///
  /// &gt; **Note:** At least one of `sourceAddresses` and `sourceIpGroups` must be specified for a rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// The address of the service behind the Firewall.
  required final pulumi.Input<String> translatedAddress,

  /// The port of the service behind the Firewall.
  required final pulumi.Input<String> translatedPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': destinationAddresses,
      'destinationPorts': destinationPorts,
      'name': name,
      'protocols': protocols,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'translatedAddress': translatedAddress,
      'translatedPort': translatedPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddresses: pulumi.decodeInput(
        map['destinationAddresses'],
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
      translatedAddress: pulumi.decodeInput(
        map['translatedAddress'],
        pulumi.decodeString,
      ),
      translatedPort: pulumi.decodeInput(
        map['translatedPort'],
        pulumi.decodeString,
      ),
    );
  }
}
