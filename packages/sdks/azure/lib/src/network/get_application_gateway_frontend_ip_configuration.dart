// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayFrontendIpConfiguration({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Static IP Address which is used.
  required final pulumi.Input<String> privateIpAddress,

  /// The allocation method used for the Private IP Address.
  required final pulumi.Input<String> privateIpAddressAllocation,

  /// The ID of the associated Private Link configuration.
  required final pulumi.Input<String> privateLinkConfigurationId,

  /// The name of the Private Link configuration in use by this Frontend IP Configuration.
  required final pulumi.Input<String> privateLinkConfigurationName,

  /// The ID of the Public IP Address which the Application Gateway will use.
  required final pulumi.Input<String> publicIpAddressId,

  /// The ID of the subnet the private link configuration is connected to.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'privateIpAddress': privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'privateLinkConfigurationId': privateLinkConfigurationId,
      'privateLinkConfigurationName': privateLinkConfigurationName,
      'publicIpAddressId': publicIpAddressId,
      'subnetId': subnetId,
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
      privateLinkConfigurationId: pulumi.decodeInput(
        map['privateLinkConfigurationId'],
        pulumi.decodeString,
      ),
      privateLinkConfigurationName: pulumi.decodeInput(
        map['privateLinkConfigurationName'],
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
