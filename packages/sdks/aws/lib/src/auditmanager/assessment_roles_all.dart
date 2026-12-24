// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentRolesAll({
  /// ARN of the IAM role.
  required final pulumi.Input<String> roleArn,

  /// Type of customer persona. For assessment creation, type must always be `PROCESS_OWNER`.
  required final pulumi.Input<String> roleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleArn': roleArn, 'roleType': roleType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      roleType: pulumi.decodeInput(map['roleType'], pulumi.decodeString),
    );
  }
}
