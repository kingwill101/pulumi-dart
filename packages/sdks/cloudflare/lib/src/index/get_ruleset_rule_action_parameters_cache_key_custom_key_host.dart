// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersCacheKeyCustomKeyHost({
  /// Whether to use the resolved host in the cache key.
  required final pulumi.Input<bool> resolved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolved': resolved};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolved: pulumi.decodeInput(map['resolved'], pulumi.decodeBool),
    );
  }
}
