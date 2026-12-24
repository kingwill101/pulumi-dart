// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubnetworksSubnetwork({
  /// Description of the subnetwork.
  required final pulumi.Input<String> description,

  /// The IP address range represented as a CIDR block.
  required final pulumi.Input<String> ipCidrRange,

  /// The name of the subnetwork.
  required final pulumi.Input<String> name,

  /// The self link of the parent network.
  required final pulumi.Input<String> network,

  /// The name of the parent network computed from `network` attribute.
  required final pulumi.Input<String> networkName,

  /// (Deprecated) The name of the parent network computed from `network` attribute. (deprecated and will be removed in a future major release. Use `networkName` instead.)
  required final pulumi.Input<String> networkSelfLink,

  /// Whether the VMs in the subnet can access Google services without assigned external IP addresses.
  required final pulumi.Input<bool> privateIpGoogleAccess,

  /// The self link of the subnetwork.
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'ipCidrRange': ipCidrRange,
      'name': name,
      'network': network,
      'networkName': networkName,
      'networkSelfLink': networkSelfLink,
      'privateIpGoogleAccess': privateIpGoogleAccess,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      ipCidrRange: pulumi.decodeInput(map['ipCidrRange'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      networkSelfLink: pulumi.decodeInput(
        map['networkSelfLink'],
        pulumi.decodeString,
      ),
      privateIpGoogleAccess: pulumi.decodeInput(
        map['privateIpGoogleAccess'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
