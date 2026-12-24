// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A label selector requirement is a selector that contains values, a key, and an operator that relates the key and values.
class const LabelSelectorRequirementLoadBalancerResponse({
  /// key is the label key that the selector applies to.
  final pulumi.Input<String?>? key,

  /// operator represents a key's relationship to a set of values. Valid operators are In and NotIn
  final pulumi.Input<String?>? operator,

  /// values is an array of string values, the values array must be non-empty.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'operator': ?operator,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
