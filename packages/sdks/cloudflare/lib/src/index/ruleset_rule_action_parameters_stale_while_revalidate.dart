// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersStaleWhileRevalidate({
  /// Whether to apply the directive only to Cloudflare's cache.
  final pulumi.Input<bool?>? cloudflareOnly,

  /// The operation to perform.
  /// Available values: "set", "remove".
  required final pulumi.Input<String> operation,

  /// The value for the directive in seconds.
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudflareOnly': ?cloudflareOnly,
      'operation': operation,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudflareOnly: pulumi.decodeOptionalInput(
        map['cloudflareOnly'],
        pulumi.decodeBool,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}
