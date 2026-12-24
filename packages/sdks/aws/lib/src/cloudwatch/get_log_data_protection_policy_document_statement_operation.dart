// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_statement_operation_audit.dart';
import 'get_log_data_protection_policy_document_statement_operation_deidentify.dart';

class const GetLogDataProtectionPolicyDocumentStatementOperation({
  /// Configures the detection of sensitive data.
  final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationAudit?
  >?
  audit,

  /// Configures the masking of sensitive data.
  ///
  /// &gt; Every policy statement must specify exactly one operation.
  final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperationDeidentify?
  >?
  deidentify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audit':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationAudit,
            Map<String, dynamic>
          >(audit, (value) => value.toMap()),
      'deidentify':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperationDeidentify,
            Map<String, dynamic>
          >(deidentify, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audit: pulumi.decodeOptionalObjectInput(
        map['audit'],
        GetLogDataProtectionPolicyDocumentStatementOperationAudit.fromMap,
      ),
      deidentify: pulumi.decodeOptionalObjectInput(
        map['deidentify'],
        GetLogDataProtectionPolicyDocumentStatementOperationDeidentify.fromMap,
      ),
    );
  }
}
