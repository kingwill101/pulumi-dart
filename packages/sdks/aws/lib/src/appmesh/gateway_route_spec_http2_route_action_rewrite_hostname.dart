// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayRouteSpecHttp2RouteActionRewriteHostname({
  /// Default target host name to write to. Valid values: `ENABLED`, `DISABLED`.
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
