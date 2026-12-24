// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthomationRuleActionIncidentTask({
  /// The description of the incident task.
  final pulumi.Input<String?>? description,

  /// The execution order of this action.
  required final pulumi.Input<int> order,

  /// The title of the incident task.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'order': order,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
