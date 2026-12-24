// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyRuleCollectionGroupNatRuleCollectionRule({
  final pulumi.Input<String?>? description,

  /// The destination IP address (including CIDR).
  final pulumi.Input<String?>? destinationAddress,
  final pulumi.Input<String?>? destinationPorts,

  /// The name which should be used for this Firewall Policy Rule Collection Group. Changing this forces a new Firewall Policy Rule Collection Group to be created.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> protocols,
  final pulumi.Input<List<String>?>? sourceAddresses,
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// Specifies the translated address.
  final pulumi.Input<String?>? translatedAddress,

  /// Specifies the translated FQDN.
  ///
  /// &gt; **Note:** Exactly one of `translatedAddress` and `translatedFqdn` should be set.
  final pulumi.Input<String?>? translatedFqdn,

  /// Specifies the translated port.
  required final pulumi.Input<int> translatedPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddress': ?destinationAddress,
      'destinationPorts': ?destinationPorts,
      'name': name,
      'protocols': protocols,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'translatedAddress': ?translatedAddress,
      'translatedFqdn': ?translatedFqdn,
      'translatedPort': translatedPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddress: pulumi.decodeOptionalInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        pulumi.decodeString,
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
      translatedAddress: pulumi.decodeOptionalInput(
        map['translatedAddress'],
        pulumi.decodeString,
      ),
      translatedFqdn: pulumi.decodeOptionalInput(
        map['translatedFqdn'],
        pulumi.decodeString,
      ),
      translatedPort: pulumi.decodeInput(
        map['translatedPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
