// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationS3({
  /// Name of the S3 Bucket to send findings to.
  required final pulumi.Input<String> bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString));
  }
}
