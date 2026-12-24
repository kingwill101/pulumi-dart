// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLBFrontendIpConfiguration({
  /// The id of the Frontend IP Configuration.
  required final pulumi.Input<String> id,

  /// Specifies the name of the Load Balancer.
  required final pulumi.Input<String> name,

  /// Private IP Address to assign to the Load Balancer.
  required final pulumi.Input<String> privateIpAddress,

  /// The allocation method for the Private IP Address used by this Load Balancer.
  required final pulumi.Input<String> privateIpAddressAllocation,

  /// The Private IP Address Version, either `IPv4` or `IPv6`.
  required final pulumi.Input<String> privateIpAddressVersion,

  /// The ID of a  Public IP Address which is associated with this Load Balancer.
  required final pulumi.Input<String> publicIpAddressId,

  /// The ID of the Subnet which is associated with the IP Configuration.
  required final pulumi.Input<String> subnetId,

  /// A list of Availability Zones which the Load Balancer's IP Addresses should be created in.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'privateIpAddress': privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'privateIpAddressVersion': privateIpAddressVersion,
      'publicIpAddressId': publicIpAddressId,
      'subnetId': subnetId,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      privateIpAddressVersion: pulumi.decodeInput(
        map['privateIpAddressVersion'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
