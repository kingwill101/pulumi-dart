// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayRewriteRuleSetRewriteRuleUrl({
  /// The components used to rewrite the URL.
  required final pulumi.Input<String> components,

  /// The URL path to rewrite.
  required final pulumi.Input<String> path,

  /// The query string to rewrite.
  required final pulumi.Input<String> queryString,

  /// Whether the URL path map is reevaluated after this rewrite has been applied.
  required final pulumi.Input<bool> reroute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components': components,
      'path': path,
      'queryString': queryString,
      'reroute': reroute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(map['components'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      queryString: pulumi.decodeInput(map['queryString'], pulumi.decodeString),
      reroute: pulumi.decodeInput(map['reroute'], pulumi.decodeBool),
    );
  }
}
