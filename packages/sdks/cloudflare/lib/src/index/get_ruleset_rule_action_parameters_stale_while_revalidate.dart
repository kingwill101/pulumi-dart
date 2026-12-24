// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersStaleWhileRevalidate({
  /// Whether to apply the directive only to Cloudflare's cache.
  required final pulumi.Input<bool> cloudflareOnly,

  /// The operation to perform.
  /// Available values: "set", "remove".
  required final pulumi.Input<String> operation,

  /// The value for the directive in seconds.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudflareOnly': cloudflareOnly,
      'operation': operation,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudflareOnly: pulumi.decodeInput(
        map['cloudflareOnly'],
        pulumi.decodeBool,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
