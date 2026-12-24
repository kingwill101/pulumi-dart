// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallManagementIpConfiguration({
  /// Specifies the name of the IP Configuration.
  required final pulumi.Input<String> name,

  /// The private IP address associated with the Firewall.
  final pulumi.Input<String?>? privateIpAddress,

  /// The ID of the Public IP Address associated with the firewall.
  ///
  /// &gt; **Note:** The Public IP must have a `Static` allocation and `Standard` SKU.
  required final pulumi.Input<String> publicIpAddressId,

  /// Reference to the subnet associated with the IP Configuration. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Management Subnet used for the Firewall must have the name `AzureFirewallManagementSubnet` and the subnet mask must be at least a `/26`.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddressId': publicIpAddressId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
