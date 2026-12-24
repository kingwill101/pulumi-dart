// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_statement_operation_audit_findings_destination.dart';

class const GetLogDataProtectionPolicyDocumentStatementOperationAudit({
  /// Configures destinations to send audit findings to.
  required final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestination
  >
  findingsDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingsDestination':
          pulumi.Input.mapInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestination,
            Map<String, dynamic>
          >(findingsDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingsDestination: pulumi.decodeObjectInput(
        map['findingsDestination'],
        GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestination
            .fromMap,
      ),
    );
  }
}
