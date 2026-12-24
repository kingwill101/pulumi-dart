// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecHttp2RouteMatchHostname({
  required final pulumi.Input<String> exact,
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': exact, 'suffix': suffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeInput(map['exact'], pulumi.decodeString),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
