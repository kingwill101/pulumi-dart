// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationCloudwatchLogs({
  /// Name of the CloudWatch Log Group to send findings to.
  required final pulumi.Input<String> logGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroup': logGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeInput(map['logGroup'], pulumi.decodeString),
    );
  }
}
