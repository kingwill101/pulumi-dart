// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayRouteSpecHttp2RouteMatchPath({
  /// Exact query parameter to match on.
  final pulumi.Input<String?>? exact,

  /// Regex used to match the path.
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': ?exact, 'regex': ?regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
