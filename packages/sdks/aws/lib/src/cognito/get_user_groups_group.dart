// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserGroupsGroup({
  /// Description of the user group.
  required final pulumi.Input<String> description,

  /// Name of the user group.
  required final pulumi.Input<String> groupName,

  /// Precedence of the user group.
  required final pulumi.Input<int> precedence,

  /// ARN of the IAM role to be associated with the user group.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'groupName': groupName,
      'precedence': precedence,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeInt),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
