// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecHttp2RouteMatchPath({
  required final pulumi.Input<String> exact,
  required final pulumi.Input<String> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': exact, 'regex': regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeInput(map['exact'], pulumi.decodeString),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
    );
  }
}
