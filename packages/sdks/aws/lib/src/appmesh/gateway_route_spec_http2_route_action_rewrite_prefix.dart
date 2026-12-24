// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayRouteSpecHttp2RouteActionRewritePrefix({
  /// Default prefix used to replace the incoming route prefix when rewritten. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? defaultPrefix,

  /// Value used to replace the incoming route prefix when rewritten.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultPrefix': ?defaultPrefix, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPrefix: pulumi.decodeOptionalInput(
        map['defaultPrefix'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
