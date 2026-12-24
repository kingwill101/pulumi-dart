// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersCacheKeyCustomKeyHost({
  /// Whether to use the resolved host in the cache key.
  final pulumi.Input<bool?>? resolved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolved': ?resolved};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolved: pulumi.decodeOptionalInput(map['resolved'], pulumi.decodeBool),
    );
  }
}
