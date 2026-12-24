// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover({
  /// For a user in an approval stage, this property indicates whether the user is a backup fallback approver
  final pulumi.Input<bool?>? backup,

  /// The object ID of the subject
  final pulumi.Input<String?>? objectId,

  /// Type of users
  required final pulumi.Input<String> subjectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': ?backup,
      'objectId': ?objectId,
      'subjectType': subjectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalInput(map['backup'], pulumi.decodeBool),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      subjectType: pulumi.decodeInput(map['subjectType'], pulumi.decodeString),
    );
  }
}
