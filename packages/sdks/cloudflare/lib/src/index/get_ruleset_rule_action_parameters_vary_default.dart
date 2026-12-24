// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersVaryDefault({
  /// How the header value is treated when building the cache key.
  /// Available values: "bypass", "passthrough", "normalize".
  required final pulumi.Input<String> action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(action: pulumi.decodeInput(map['action'], pulumi.decodeString));
  }
}
