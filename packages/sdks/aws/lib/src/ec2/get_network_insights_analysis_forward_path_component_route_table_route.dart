// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInsightsAnalysisForwardPathComponentRouteTableRoute({
  required final pulumi.Input<String> destinationCidr,
  required final pulumi.Input<String> destinationPrefixListId,
  required final pulumi.Input<String> egressOnlyInternetGatewayId,
  required final pulumi.Input<String> gatewayId,
  required final pulumi.Input<String> instanceId,
  required final pulumi.Input<String> natGatewayId,
  required final pulumi.Input<String> networkInterfaceId,
  required final pulumi.Input<String> origin,
  required final pulumi.Input<String> transitGatewayId,
  required final pulumi.Input<String> vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidr': destinationCidr,
      'destinationPrefixListId': destinationPrefixListId,
      'egressOnlyInternetGatewayId': egressOnlyInternetGatewayId,
      'gatewayId': gatewayId,
      'instanceId': instanceId,
      'natGatewayId': natGatewayId,
      'networkInterfaceId': networkInterfaceId,
      'origin': origin,
      'transitGatewayId': transitGatewayId,
      'vpcPeeringConnectionId': vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidr: pulumi.decodeInput(
        map['destinationCidr'],
        pulumi.decodeString,
      ),
      destinationPrefixListId: pulumi.decodeInput(
        map['destinationPrefixListId'],
        pulumi.decodeString,
      ),
      egressOnlyInternetGatewayId: pulumi.decodeInput(
        map['egressOnlyInternetGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      natGatewayId: pulumi.decodeInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
