// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MulticastGroupSource resources.
class const MulticastGroupSourceState({
  /// The IP address assigned to the transit gateway multicast group.
  final pulumi.Input<String?>? groupIpAddress,

  /// The group members' network interface ID to register with the transit gateway multicast group.
  final pulumi.Input<String?>? networkInterfaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the transit gateway multicast domain.
  final pulumi.Input<String?>? transitGatewayMulticastDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIpAddress': ?groupIpAddress,
      'networkInterfaceId': ?networkInterfaceId,
      'region': ?region,
      'transitGatewayMulticastDomainId': ?transitGatewayMulticastDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIpAddress: pulumi.decodeOptionalInput(
        map['groupIpAddress'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayMulticastDomainId: pulumi.decodeOptionalInput(
        map['transitGatewayMulticastDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
