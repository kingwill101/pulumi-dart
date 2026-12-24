// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Activity dependency information.
class const ActivityDependencyResponse({
  /// Activity name.
  required final pulumi.Input<String> activity,

  /// Match-Condition for the dependency.
  required final pulumi.Input<List<String>> dependencyConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activity': activity,
      'dependencyConditions': dependencyConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activity: pulumi.decodeInput(map['activity'], pulumi.decodeString),
      dependencyConditions: pulumi.decodeInput(
        map['dependencyConditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
