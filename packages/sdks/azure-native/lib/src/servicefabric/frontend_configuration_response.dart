// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the frontend configurations for the node type.
class const FrontendConfigurationResponse({
  /// The resource Id of application gateway backend address pool. The format of the resource Id is '/subscriptions/&lt;subscriptionId&gt;/resourceGroups/&lt;resourceGroupName&gt;/providers/Microsoft.Network/applicationGateways/&lt;applicationGatewayName&gt;/backendAddressPools/&lt;backendAddressPoolName&gt;'.
  final pulumi.Input<String?>? applicationGatewayBackendAddressPoolId,

  /// The IP address type of this frontend configuration. If omitted the default value is IPv4.
  final pulumi.Input<String?>? ipAddressType,

  /// The resource Id of the Load Balancer backend address pool that the VM instances of the node type are associated with. The format of the resource Id is '/subscriptions/&lt;subscriptionId&gt;/resourceGroups/&lt;resourceGroupName&gt;/providers/Microsoft.Network/loadBalancers/&lt;loadBalancerName&gt;/backendAddressPools/&lt;backendAddressPoolName&gt;'.
  final pulumi.Input<String?>? loadBalancerBackendAddressPoolId,

  /// The resource Id of the Load Balancer inbound NAT pool that the VM instances of the node type are associated with. The format of the resource Id is '/subscriptions/&lt;subscriptionId&gt;/resourceGroups/&lt;resourceGroupName&gt;/providers/Microsoft.Network/loadBalancers/&lt;loadBalancerName&gt;/inboundNatPools/&lt;inboundNatPoolName&gt;'.
  final pulumi.Input<String?>? loadBalancerInboundNatPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPoolId':
          ?applicationGatewayBackendAddressPoolId,
      'ipAddressType': ?ipAddressType,
      'loadBalancerBackendAddressPoolId': ?loadBalancerBackendAddressPoolId,
      'loadBalancerInboundNatPoolId': ?loadBalancerInboundNatPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPoolId: pulumi.decodeOptionalInput(
        map['applicationGatewayBackendAddressPoolId'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      loadBalancerBackendAddressPoolId: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPoolId'],
        pulumi.decodeString,
      ),
      loadBalancerInboundNatPoolId: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
