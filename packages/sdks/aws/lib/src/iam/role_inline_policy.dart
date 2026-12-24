// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoleInlinePolicy({
  /// Name of the role policy.
  final pulumi.Input<String?>? name,

  /// Policy document as a JSON formatted string.
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
