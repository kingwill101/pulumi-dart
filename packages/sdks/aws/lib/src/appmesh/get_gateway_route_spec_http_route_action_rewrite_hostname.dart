// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecHttpRouteActionRewriteHostname({
  required final pulumi.Input<String> defaultTargetHostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultTargetHostname': defaultTargetHostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTargetHostname: pulumi.decodeInput(
        map['defaultTargetHostname'],
        pulumi.decodeString,
      ),
    );
  }
}
