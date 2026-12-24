// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulePredicate({
  /// Unique identifier of a predicate, such as the ID of a `ByteMatchSet` or `IPSet`.
  required final pulumi.Input<String> dataId,

  /// Whether to use the settings or the negated settings that you specified in the objects.
  required final pulumi.Input<bool> negated,

  /// Type of predicate in a rule. Valid values: `ByteMatch`, `GeoMatch`, `IPMatch`, `RegexMatch`, `SizeConstraint`, `SqlInjectionMatch`, or `XssMatch`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataId': dataId,
      'negated': negated,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataId: pulumi.decodeInput(map['dataId'], pulumi.decodeString),
      negated: pulumi.decodeInput(map['negated'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
