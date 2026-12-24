// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAnalysisForwardPathComponentRouteTableRoute({
  final pulumi.Input<String?>? destinationCidr,
  final pulumi.Input<String?>? destinationPrefixListId,
  final pulumi.Input<String?>? egressOnlyInternetGatewayId,
  final pulumi.Input<String?>? gatewayId,
  final pulumi.Input<String?>? instanceId,
  final pulumi.Input<String?>? natGatewayId,
  final pulumi.Input<String?>? networkInterfaceId,
  final pulumi.Input<String?>? origin,
  final pulumi.Input<String?>? transitGatewayId,
  final pulumi.Input<String?>? vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidr': ?destinationCidr,
      'destinationPrefixListId': ?destinationPrefixListId,
      'egressOnlyInternetGatewayId': ?egressOnlyInternetGatewayId,
      'gatewayId': ?gatewayId,
      'instanceId': ?instanceId,
      'natGatewayId': ?natGatewayId,
      'networkInterfaceId': ?networkInterfaceId,
      'origin': ?origin,
      'transitGatewayId': ?transitGatewayId,
      'vpcPeeringConnectionId': ?vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidr: pulumi.decodeOptionalInput(
        map['destinationCidr'],
        pulumi.decodeString,
      ),
      destinationPrefixListId: pulumi.decodeOptionalInput(
        map['destinationPrefixListId'],
        pulumi.decodeString,
      ),
      egressOnlyInternetGatewayId: pulumi.decodeOptionalInput(
        map['egressOnlyInternetGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeOptionalInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcPeeringConnectionId: pulumi.decodeOptionalInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
