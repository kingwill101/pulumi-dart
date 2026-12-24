// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NSX DHCP Relay
class const WorkloadNetworkDhcpRelay({
  /// Type of DHCP: SERVER or RELAY.
  /// Expected value is 'RELAY'.
  required final pulumi.Input<String> dhcpType,

  /// Display name of the DHCP entity.
  final pulumi.Input<String?>? displayName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// DHCP Relay Addresses. Max 3.
  final pulumi.Input<List<String>?>? serverAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpType': dhcpType,
      'displayName': ?displayName,
      'revision': ?revision,
      'serverAddresses': ?serverAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpType: pulumi.decodeInput(map['dhcpType'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      serverAddresses: pulumi.decodeOptionalInput(
        map['serverAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
