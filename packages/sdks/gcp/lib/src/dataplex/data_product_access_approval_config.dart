// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProductAccessApprovalConfig({
  /// Specifies the email addresses of users who are potential approvers.
  final pulumi.Input<List<String>?>? approverEmails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'approverEmails': ?approverEmails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approverEmails: pulumi.decodeOptionalInput(
        map['approverEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
