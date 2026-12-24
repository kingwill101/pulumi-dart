// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiGatewayDynamicRoutingRouteElementOutputsFallback({
  final pulumi.Input<String?>? elementId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'elementId': ?elementId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementId: pulumi.decodeOptionalInput(
        map['elementId'],
        pulumi.decodeString,
      ),
    );
  }
}
