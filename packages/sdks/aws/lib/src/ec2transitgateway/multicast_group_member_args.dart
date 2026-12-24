// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_multicast_group_member_multicast_group_member_args_doc}
/// The set of arguments for MulticastGroupMember.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_multicast_group_member_multicast_group_member_args_doc}
class const MulticastGroupMemberArgs({
  /// The IP address assigned to the transit gateway multicast group.
  required final pulumi.Input<String> groupIpAddress,

  /// The group members' network interface ID to register with the transit gateway multicast group.
  required final pulumi.Input<String> networkInterfaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the transit gateway multicast domain.
  required final pulumi.Input<String> transitGatewayMulticastDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIpAddress': groupIpAddress,
      'networkInterfaceId': networkInterfaceId,
      'region': ?region,
      'transitGatewayMulticastDomainId': transitGatewayMulticastDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIpAddress: pulumi.decodeInput(
        map['groupIpAddress'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayMulticastDomainId: pulumi.decodeInput(
        map['transitGatewayMulticastDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
