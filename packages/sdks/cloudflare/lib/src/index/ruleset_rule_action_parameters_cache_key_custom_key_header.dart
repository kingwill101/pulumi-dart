// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersCacheKeyCustomKeyHeader({
  /// A list of headers to check for the presence of. The presence of these headers is included in the cache key.
  final pulumi.Input<List<String>?>? checkPresences,

  /// A mapping of header names to a list of values. If a header is present in the request and contains any of the values provided, its value is included in the cache key.
  final pulumi.Input<Map<String, List<String>>?>? contains,

  /// Whether to exclude the origin header in the cache key.
  final pulumi.Input<bool?>? excludeOrigin,

  /// A list of headers to include in the cache key.
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPresences': ?checkPresences,
      'contains': ?contains,
      'excludeOrigin': ?excludeOrigin,
      'includes': ?includes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPresences: pulumi.decodeOptionalInput(
        map['checkPresences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      excludeOrigin: pulumi.decodeOptionalInput(
        map['excludeOrigin'],
        pulumi.decodeBool,
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
