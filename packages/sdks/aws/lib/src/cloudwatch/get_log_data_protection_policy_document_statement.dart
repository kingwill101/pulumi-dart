// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_statement_operation.dart';

class const GetLogDataProtectionPolicyDocumentStatement({
  /// Set of at least 1 sensitive data identifiers that you want to mask. Read more in [Types of data that you can protect](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/protect-sensitive-log-data-types.html).
  required final pulumi.Input<List<String>> dataIdentifiers,

  /// Configures the data protection operation applied by this statement.
  required final pulumi.Input<
    GetLogDataProtectionPolicyDocumentStatementOperation
  >
  operation,

  /// Name of this statement.
  final pulumi.Input<String?>? sid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIdentifiers': dataIdentifiers,
      'operation':
          pulumi.Input.mapInputValue<
            GetLogDataProtectionPolicyDocumentStatementOperation,
            Map<String, dynamic>
          >(operation, (value) => value.toMap()),
      'sid': ?sid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIdentifiers: pulumi.decodeInput(
        map['dataIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operation: pulumi.decodeObjectInput(
        map['operation'],
        GetLogDataProtectionPolicyDocumentStatementOperation.fromMap,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
    );
  }
}
