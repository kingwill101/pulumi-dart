// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersCacheKeyCustomKeyUser({
  /// Whether to use the user agent's device type in the cache key.
  required final pulumi.Input<bool> deviceType,

  /// Whether to use the user agents's country in the cache key.
  required final pulumi.Input<bool> geo,

  /// Whether to use the user agent's language in the cache key.
  required final pulumi.Input<bool> lang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceType': deviceType,
      'geo': geo,
      'lang': lang,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceType: pulumi.decodeInput(map['deviceType'], pulumi.decodeBool),
      geo: pulumi.decodeInput(map['geo'], pulumi.decodeBool),
      lang: pulumi.decodeInput(map['lang'], pulumi.decodeBool),
    );
  }
}
