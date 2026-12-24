// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Prefix Rule properties.
class const IpPrefixRuleResponse({
  /// Action to be taken on the configuration. Example: Permit | Deny.
  required final pulumi.Input<String> action,

  /// Specify prefix-list bounds.
  final pulumi.Input<String?>? condition,

  /// Network Prefix specifying IPv4/IPv6 packets to be permitted or denied. Example: 1.1.1.0/24 | 3FFE:FFFF:0:CD30::/126
  required final pulumi.Input<String> networkPrefix,

  /// Sequence to insert to/delete from existing route. Prefix lists are evaluated starting with the lowest sequence number and continue down the list until a match is made. Once a match is made, the permit or deny statement is applied to that network and the rest of the list is ignored.
  required final pulumi.Input<double> sequenceNumber,

  /// SubnetMaskLength gives the minimum NetworkPrefix length to be matched. Possible values for IPv4 are 1 - 32 . Possible values of IPv6 are 1 - 128.
  final pulumi.Input<String?>? subnetMaskLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'condition': ?condition,
      'networkPrefix': networkPrefix,
      'sequenceNumber': sequenceNumber,
      'subnetMaskLength': ?subnetMaskLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      networkPrefix: pulumi.decodeInput(
        map['networkPrefix'],
        pulumi.decodeString,
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
      subnetMaskLength: pulumi.decodeOptionalInput(
        map['subnetMaskLength'],
        pulumi.decodeString,
      ),
    );
  }
}
