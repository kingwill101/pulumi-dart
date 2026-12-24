// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_nat_gateway_get_nat_gateway_args_doc}
/// Arguments for getNatGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_nat_gateway_get_nat_gateway_args_doc}
class const GetNatGatewayArgs({
  /// Specifies the Name of the NAT Gateway.
  required final pulumi.Input<String> name,

  /// A list of existing Public IP Address resource IDs which the NAT Gateway is using.
  final pulumi.Input<List<String>?>? publicIpAddressIds,

  /// A list of existing Public IP Prefix resource IDs which the NAT Gateway is using.
  final pulumi.Input<List<String>?>? publicIpPrefixIds,

  /// Specifies the name of the Resource Group where the NAT Gateway exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'publicIpAddressIds': ?publicIpAddressIds,
      'publicIpPrefixIds': ?publicIpPrefixIds,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicIpAddressIds: pulumi.decodeOptionalInput(
        map['publicIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpPrefixIds: pulumi.decodeOptionalInput(
        map['publicIpPrefixIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
