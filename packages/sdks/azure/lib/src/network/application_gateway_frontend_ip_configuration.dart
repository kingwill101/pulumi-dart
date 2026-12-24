// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayFrontendIpConfiguration({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the Frontend IP Configuration.
  required final pulumi.Input<String> name,

  /// The Private IP Address to use for the Application Gateway.
  final pulumi.Input<String?>? privateIpAddress,

  /// The Allocation Method for the Private IP Address. Possible values are `Dynamic` and `Static`. Defaults to `Dynamic`.
  final pulumi.Input<String?>? privateIpAddressAllocation,

  /// The ID of the associated private link configuration.
  final pulumi.Input<String?>? privateLinkConfigurationId,

  /// The name of the private link configuration to use for this frontend IP configuration.
  final pulumi.Input<String?>? privateLinkConfigurationName,

  /// The ID of a Public IP Address which the Application Gateway should use. The allocation method for the Public IP Address depends on the `sku` of this Application Gateway. Please refer to the [Azure documentation for public IP addresses](https://docs.microsoft.com/azure/virtual-network/public-ip-addresses#application-gateways) for details.
  final pulumi.Input<String?>? publicIpAddressId,

  /// The ID of the Subnet.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddressAllocation': ?privateIpAddressAllocation,
      'privateLinkConfigurationId': ?privateLinkConfigurationId,
      'privateLinkConfigurationName': ?privateLinkConfigurationName,
      'publicIpAddressId': ?publicIpAddressId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeOptionalInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      privateLinkConfigurationId: pulumi.decodeOptionalInput(
        map['privateLinkConfigurationId'],
        pulumi.decodeString,
      ),
      privateLinkConfigurationName: pulumi.decodeOptionalInput(
        map['privateLinkConfigurationName'],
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
