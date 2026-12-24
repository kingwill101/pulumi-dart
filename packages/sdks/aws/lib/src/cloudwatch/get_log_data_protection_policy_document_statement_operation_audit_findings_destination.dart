// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_statement_operation_audit_findings_destination_cloudwatch_logs.dart';
import 'get_log_data_protection_policy_document_statement_operation_audit_findings_destination_firehose.dart';
import 'get_log_data_protection_policy_document_statement_operation_audit_findings_destination_s3.dart';

class const GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestination({
  /// Configures CloudWatch Logs as a findings destination.
  final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationCloudwatchLogs?
  >?
  cloudwatchLogs,

  /// Configures Kinesis Firehose as a findings destination.
  final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationFirehose?
  >?
  firehose,

  /// Configures S3 as a findings destination.
  final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationCloudwatchLogs
            .fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationFirehose
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationS3
            .fromMap,
      ),
    );
  }
}
