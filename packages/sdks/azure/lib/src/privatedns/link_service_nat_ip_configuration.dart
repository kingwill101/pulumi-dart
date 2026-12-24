// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkServiceNatIpConfiguration({
  /// Specifies the name which should be used for the NAT IP Configuration.
  required final pulumi.Input<String> name,

  /// Is this is the Primary IP Configuration?
  required final pulumi.Input<bool> primary,

  /// Specifies a Private Static IP Address for this IP Configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// The version of the IP Protocol which should be used. At this time the only supported value is `IPv4`. Defaults to `IPv4`.
  final pulumi.Input<String?>? privateIpAddressVersion,

  /// Specifies the ID of the Subnet which should be used for the Private Link Service.
  ///
  /// &gt; **Note:** Verify that the Subnet's `enforcePrivateLinkServiceNetworkPolicies` attribute is set to `true`.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'primary': primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddressVersion': ?privateIpAddressVersion,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressVersion: pulumi.decodeOptionalInput(
        map['privateIpAddressVersion'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
