// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_arm_reference_response.dart';
import 'network_security_group_arm_reference_response.dart';
import 'route_table_response.dart';
import 'virtual_network_subnet_ip_configuration_reference_response.dart';
import 'virtual_network_subnet_status_response.dart';

/// VirtualNetwork subnet resource
class const VirtualNetworkSubnetPropertiesResponse({
  /// Subnet CIDR
  required final pulumi.Input<String> addressPrefix,

  /// List of ip configurations for the subnet
  required final pulumi.Input<
    List<VirtualNetworkSubnetIpConfigurationReferenceResponse>
  >
  ipConfigurations,

  /// Nat Gateway attached to the subnet for non-vnet traffic.
  final pulumi.Input<NatGatewayArmReferenceResponse?>? natGateway,

  /// Network Security Group attached to the subnet.
  final pulumi.Input<NetworkSecurityGroupArmReferenceResponse?>?
  networkSecurityGroup,

  /// The provisioning state of the virtual network subnet resource.
  required final pulumi.Input<String> provisioningState,

  /// RouteTable defining custom routes for the subnet.
  final pulumi.Input<RouteTableResponse?>? routeTable,

  /// The observed status of the virtual network subnet resource.
  required final pulumi.Input<VirtualNetworkSubnetStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkSubnetIpConfigurationReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkSubnetIpConfigurationReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewayArmReferenceResponse,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroupArmReferenceResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTableResponse,
            Map<String, dynamic>
          >(routeTable, (value) => value.toMap()),
      'status':
          pulumi.Input.mapInputValue<
            VirtualNetworkSubnetStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkSubnetIpConfigurationReferenceResponse.fromMap,
        ),
      ),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        NatGatewayArmReferenceResponse.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupArmReferenceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTableResponse.fromMap,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        VirtualNetworkSubnetStatusResponse.fromMap,
      ),
    );
  }
}
