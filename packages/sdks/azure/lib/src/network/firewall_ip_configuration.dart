// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallIpConfiguration({
  /// Specifies the name of the IP Configuration.
  required final pulumi.Input<String> name,

  /// The private IP address associated with the Firewall.
  final pulumi.Input<String?>? privateIpAddress,

  /// The ID of the Public IP Address associated with the firewall.
  ///
  /// &gt; **Note:** A public ip address is required unless a `managementIpConfiguration` block is specified.
  ///
  /// &gt; **Note:** When multiple `ipConfiguration` blocks with `publicIpAddressId` are configured, `pulumi up` will raise an error when one or some of these `ipConfiguration` blocks are removed. because the `publicIpAddressId` is still used by the `firewall` resource until the `firewall` resource is updated. and the destruction of `azure.network.PublicIp` happens before the update of firewall by default. to destroy of `azure.network.PublicIp` will cause the error. The workaround is to set `create_before_destroy=true` to the `azure.network.PublicIp` resource `lifecycle` block. See more detail: destroying.md#create-before-destroy
  ///
  /// &gt; **Note:** The Public IP must have a `Static` allocation and `Standard` SKU.
  final pulumi.Input<String?>? publicIpAddressId,

  /// Reference to the subnet associated with the IP Configuration. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Subnet used for the Firewall must have the name `AzureFirewallSubnet` and the subnet mask must be at least a `/26`.
  ///
  /// &gt; **Note:** At least one and only one `ipConfiguration` block may contain a `subnetId`.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddressId': ?publicIpAddressId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
