// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersCacheKeyCustomKeyCookie({
  /// A list of cookies to check for the presence of. The presence of these cookies is included in the cache key.
  required final pulumi.Input<List<String>> checkPresences,

  /// A list of cookies to include in the cache key.
  required final pulumi.Input<List<String>> includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPresences': checkPresences,
      'includes': includes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPresences: pulumi.decodeInput(
        map['checkPresences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
