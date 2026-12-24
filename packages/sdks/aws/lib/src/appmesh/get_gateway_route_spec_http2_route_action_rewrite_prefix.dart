// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecHttp2RouteActionRewritePrefix({
  required final pulumi.Input<String> defaultPrefix,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultPrefix': defaultPrefix, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPrefix: pulumi.decodeInput(
        map['defaultPrefix'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
