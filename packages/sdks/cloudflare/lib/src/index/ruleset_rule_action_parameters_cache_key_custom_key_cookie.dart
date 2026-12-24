// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersCacheKeyCustomKeyCookie({
  /// A list of cookies to check for the presence of. The presence of these cookies is included in the cache key.
  final pulumi.Input<List<String>?>? checkPresences,

  /// A list of cookies to include in the cache key.
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPresences': ?checkPresences,
      'includes': ?includes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPresences: pulumi.decodeOptionalInput(
        map['checkPresences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
