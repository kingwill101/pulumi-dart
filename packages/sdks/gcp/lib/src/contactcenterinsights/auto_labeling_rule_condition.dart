// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoLabelingRuleCondition({
  /// A optional CEL expression to be evaluated as a boolean value.
  /// Once evaluated as true, then we will proceed with the value evaluation.
  /// An empty condition will be auto evaluated as true.
  final pulumi.Input<String?>? condition,

  /// CEL expression to be evaluated as the value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'condition': ?condition, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
