// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NSX DHCP Relay
class const WorkloadNetworkDhcpRelayResponse({
  /// Type of DHCP: SERVER or RELAY.
  /// Expected value is 'RELAY'.
  required final pulumi.Input<String> dhcpType,

  /// Display name of the DHCP entity.
  final pulumi.Input<String?>? displayName,

  /// The provisioning state
  required final pulumi.Input<String> provisioningState,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// NSX Segments consuming DHCP.
  required final pulumi.Input<List<String>> segments,

  /// DHCP Relay Addresses. Max 3.
  final pulumi.Input<List<String>?>? serverAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpType': dhcpType,
      'displayName': ?displayName,
      'provisioningState': provisioningState,
      'revision': ?revision,
      'segments': segments,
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
      serverAddresses: pulumi.decodeOptionalInput(
        map['serverAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
