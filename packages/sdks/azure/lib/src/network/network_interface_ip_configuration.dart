// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInterfaceIpConfiguration({
  /// The Frontend IP Configuration ID of a Gateway SKU Load Balancer.
  final pulumi.Input<String?>? gatewayLoadBalancerFrontendIpConfigurationId,

  /// A name used for this IP Configuration.
  required final pulumi.Input<String> name,

  /// Is this the Primary IP Configuration? Must be `true` for the first `ipConfiguration` when multiple are specified. Defaults to `false`.
  final pulumi.Input<bool?>? primary,

  /// The first private IP address of the network interface.
  final pulumi.Input<String?>? privateIpAddress,

  /// The allocation method used for the Private IP Address. Possible values are `Dynamic` and `Static`.
  ///
  /// &gt; **Note:** `Dynamic` means "An IP is automatically assigned during creation of this Network Interface"; `Static` means "User supplied IP address will be used"
  required final pulumi.Input<String> privateIpAddressAllocation,

  /// The IP Version to use. Possible values are `IPv4` or `IPv6`. Defaults to `IPv4`.
  final pulumi.Input<String?>? privateIpAddressVersion,

  /// Reference to a Public IP Address to associate with this NIC
  final pulumi.Input<String?>? publicIpAddressId,

  /// The ID of the Subnet where this Network Interface should be located in.
  ///
  /// &gt; **Note:** This is required when `privateIpAddressVersion` is set to `IPv4`.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayLoadBalancerFrontendIpConfigurationId':
          ?gatewayLoadBalancerFrontendIpConfigurationId,
      'name': name,
      'primary': ?primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'privateIpAddressVersion': ?privateIpAddressVersion,
      'publicIpAddressId': ?publicIpAddressId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayLoadBalancerFrontendIpConfigurationId: pulumi.decodeOptionalInput(
        map['gatewayLoadBalancerFrontendIpConfigurationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      privateIpAddressVersion: pulumi.decodeOptionalInput(
        map['privateIpAddressVersion'],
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
