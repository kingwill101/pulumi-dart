// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute({
  final pulumi.Input<String?>? attachmentId,
  final pulumi.Input<String?>? destinationCidr,
  final pulumi.Input<String?>? prefixListId,
  final pulumi.Input<String?>? resourceId,
  final pulumi.Input<String?>? resourceType,
  final pulumi.Input<String?>? routeOrigin,
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'destinationCidr': ?destinationCidr,
      'prefixListId': ?prefixListId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'routeOrigin': ?routeOrigin,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      destinationCidr: pulumi.decodeOptionalInput(
        map['destinationCidr'],
        pulumi.decodeString,
      ),
      prefixListId: pulumi.decodeOptionalInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      routeOrigin: pulumi.decodeOptionalInput(
        map['routeOrigin'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
