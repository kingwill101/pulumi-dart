// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteTableRoutesRoute({
  /// The CIDR used for route destination matches.
  required final pulumi.Input<String> destinationCidrBlock,

  /// The ID of the prefix list used for destination matches.
  required final pulumi.Input<String> prefixListId,

  /// The current state of the route, can be `active`, `deleted`, `pending`, `blackhole`, `deleting`.
  required final pulumi.Input<String> state,

  /// The ID of the transit gateway route table announcement, most of the time it is an empty string.
  required final pulumi.Input<String> transitGatewayRouteTableAnnouncementId,

  /// The type of the route, can be `propagated` or `static`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': destinationCidrBlock,
      'prefixListId': prefixListId,
      'state': state,
      'transitGatewayRouteTableAnnouncementId':
          transitGatewayRouteTableAnnouncementId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      prefixListId: pulumi.decodeInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      transitGatewayRouteTableAnnouncementId: pulumi.decodeInput(
        map['transitGatewayRouteTableAnnouncementId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
