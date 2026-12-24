// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersNoCache({
  /// Whether to apply the directive only to Cloudflare's cache.
  final pulumi.Input<bool?>? cloudflareOnly,

  /// The operation to perform.
  /// Available values: "set", "remove".
  required final pulumi.Input<String> operation,

  /// The qualifiers for the directive.
  final pulumi.Input<List<String>?>? qualifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudflareOnly': ?cloudflareOnly,
      'operation': operation,
      'qualifiers': ?qualifiers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudflareOnly: pulumi.decodeOptionalInput(
        map['cloudflareOnly'],
        pulumi.decodeBool,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      qualifiers: pulumi.decodeOptionalInput(
        map['qualifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
