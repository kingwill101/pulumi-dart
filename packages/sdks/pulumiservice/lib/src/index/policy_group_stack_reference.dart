// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a stack within a policy group.
class const PolicyGroupStackReference({
  /// The name of the stack.
  required final pulumi.Input<String> name,

  /// The routing project name (also known as project name).
  required final pulumi.Input<String> routingProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'routingProject': routingProject};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routingProject: pulumi.decodeInput(
        map['routingProject'],
        pulumi.decodeString,
      ),
    );
  }
}
