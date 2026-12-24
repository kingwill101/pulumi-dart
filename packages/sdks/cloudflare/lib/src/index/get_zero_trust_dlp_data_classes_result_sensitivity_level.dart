// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpDataClassesResultSensitivityLevel({
  required final pulumi.Input<String> groupId,
  required final pulumi.Input<String> levelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'levelId': levelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      levelId: pulumi.decodeInput(map['levelId'], pulumi.decodeString),
    );
  }
}
