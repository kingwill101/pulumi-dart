// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NSX DHCP Server
class const WorkloadNetworkDhcpServerResponse({
  /// Type of DHCP: SERVER or RELAY.
  /// Expected value is 'SERVER'.
  required final pulumi.Input<String> dhcpType,

  /// Display name of the DHCP entity.
  final pulumi.Input<String?>? displayName,

  /// DHCP Server Lease Time.
  final pulumi.Input<double?>? leaseTime,

  /// The provisioning state
  required final pulumi.Input<String> provisioningState,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// NSX Segments consuming DHCP.
  required final pulumi.Input<List<String>> segments,

  /// DHCP Server Address.
  final pulumi.Input<String?>? serverAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpType': dhcpType,
      'displayName': ?displayName,
      'leaseTime': ?leaseTime,
      'provisioningState': provisioningState,
      'revision': ?revision,
      'segments': segments,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      segments: pulumi.decodeInput(
        map['segments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverAddress: pulumi.decodeOptionalInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
