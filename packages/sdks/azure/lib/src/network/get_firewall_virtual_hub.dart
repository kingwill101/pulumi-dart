// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallVirtualHub({
  /// The private IP address associated with the Azure Firewall.
  required final pulumi.Input<String> privateIpAddress,

  /// The list of public IP addresses associated with the Azure Firewall.
  required final pulumi.Input<List<String>> publicIpAddresses,

  /// The number of public IPs assigned to the Azure Firewall.
  required final pulumi.Input<int> publicIpCount,

  /// The ID of the Virtual Hub where the Azure Firewall resides in.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': privateIpAddress,
      'publicIpAddresses': publicIpAddresses,
      'publicIpCount': publicIpCount,
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpCount: pulumi.decodeInput(map['publicIpCount'], pulumi.decodeInt),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
