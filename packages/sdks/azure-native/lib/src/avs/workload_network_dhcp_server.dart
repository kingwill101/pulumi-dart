// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NSX DHCP Server
class const WorkloadNetworkDhcpServer({
  /// Type of DHCP: SERVER or RELAY.
  /// Expected value is 'SERVER'.
  required final pulumi.Input<String> dhcpType,

  /// Display name of the DHCP entity.
  final pulumi.Input<String?>? displayName,

  /// DHCP Server Lease Time.
  final pulumi.Input<double?>? leaseTime,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// DHCP Server Address.
  final pulumi.Input<String?>? serverAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpType': dhcpType,
      'displayName': ?displayName,
      'leaseTime': ?leaseTime,
      'revision': ?revision,
      'serverAddress': ?serverAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpType: pulumi.decodeInput(map['dhcpType'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      leaseTime: pulumi.decodeOptionalInput(
        map['leaseTime'],
        pulumi.decodeNumber,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      serverAddress: pulumi.decodeOptionalInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
