// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersVaryHeaders({
  /// How the header value is treated when building the cache key.
  /// Available values: "bypass", "passthrough", "normalize".
  required final pulumi.Input<String> action,

  /// The set of languages to normalize against. Only valid for the `accept-language` header.
  final pulumi.Input<List<String>?>? languages,

  /// The set of media types to normalize against. Only valid for the `accept` header.
  final pulumi.Input<List<String>?>? mediaTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'languages': ?languages,
      'mediaTypes': ?mediaTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      languages: pulumi.decodeOptionalInput(
        map['languages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mediaTypes: pulumi.decodeOptionalInput(
        map['mediaTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
