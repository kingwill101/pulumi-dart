// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute({
  required final pulumi.Input<String> attachmentId,
  required final pulumi.Input<String> destinationCidr,
  required final pulumi.Input<String> prefixListId,
  required final pulumi.Input<String> resourceId,
  required final pulumi.Input<String> resourceType,
  required final pulumi.Input<String> routeOrigin,
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'destinationCidr': destinationCidr,
      'prefixListId': prefixListId,
      'resourceId': resourceId,
      'resourceType': resourceType,
      'routeOrigin': routeOrigin,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      destinationCidr: pulumi.decodeInput(
        map['destinationCidr'],
        pulumi.decodeString,
      ),
      prefixListId: pulumi.decodeInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      routeOrigin: pulumi.decodeInput(map['routeOrigin'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
