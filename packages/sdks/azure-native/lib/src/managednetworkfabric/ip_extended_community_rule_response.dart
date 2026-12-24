// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of IP Extended Community Rules.
class const IpExtendedCommunityRuleResponse({
  /// Action to be taken on the configuration. Example: Permit | Deny.
  required final pulumi.Input<String> action,

  /// Route Target List.The expected formats are ASN(plain):NN &gt;&gt; example 4294967294:50, ASN.ASN:NN &gt;&gt; example 65533.65333:40, IP-address:NN &gt;&gt; example 10.10.10.10:65535. The possible values of ASN,NN are in range of 0-65535, ASN(plain) is in range of 0-4294967295.
  required final pulumi.Input<List<String>> routeTargets,

  /// Sequence to insert to/delete from existing route. Prefix lists are evaluated starting with the lowest sequence number and continue down the list until a match is made. Once a match is made, the permit or deny statement is applied to that network and the rest of the list is ignored.
  required final pulumi.Input<double> sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'routeTargets': routeTargets,
      'sequenceNumber': sequenceNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      routeTargets: pulumi.decodeInput(
        map['routeTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
    );
  }
}
