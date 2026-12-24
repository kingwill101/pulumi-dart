// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallVirtualHub({
  /// The private IP address associated with the Firewall.
  final pulumi.Input<String?>? privateIpAddress,

  /// The list of public IP addresses associated with the Firewall.
  final pulumi.Input<List<String>?>? publicIpAddresses,

  /// Specifies the number of public IPs to assign to the Firewall. Defaults to `1`.
  final pulumi.Input<int?>? publicIpCount,

  /// Specifies the ID of the Virtual Hub where the Firewall resides in.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddresses': ?publicIpAddresses,
      'publicIpCount': ?publicIpCount,
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpCount: pulumi.decodeOptionalInput(
        map['publicIpCount'],
        pulumi.decodeInt,
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
