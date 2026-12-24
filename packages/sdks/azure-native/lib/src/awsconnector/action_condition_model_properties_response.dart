// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ActionConditionModelProperties
class const ActionConditionModelPropertiesResponse({
  /// Logic to apply to the filtering conditions. You can specify that, in order to satisfy the filter, a log must match all conditions or must match at least one condition.
  final pulumi.Input<String?>? action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
    );
  }
}
