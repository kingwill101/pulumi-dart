// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolAccountRecoverySettingRecoveryMechanism({
  /// Recovery method for a user. Can be of the following: `verifiedEmail`, `verifiedPhoneNumber`, and `adminOnly`.
  required final pulumi.Input<String> name,

  /// Positive integer specifying priority of a method with 1 being the highest priority.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'priority': priority};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
