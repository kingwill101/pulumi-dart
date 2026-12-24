// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolAccountRecoverySettingRecoveryMechanism({
  /// - Name of the attribute.
  required final pulumi.Input<String> name,

  /// - Priority of this mechanism in the recovery process (lower numbers are higher priority).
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
