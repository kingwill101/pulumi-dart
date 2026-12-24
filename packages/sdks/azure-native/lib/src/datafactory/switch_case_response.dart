// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Switch cases with have a value and corresponding activities.
class const SwitchCaseResponse({
  /// List of activities to execute for satisfied case condition.
  final pulumi.Input<List<dynamic>?>? activities,

  /// Expected value that satisfies the expression result of the 'on' property.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'activities': ?activities, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptionalInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
