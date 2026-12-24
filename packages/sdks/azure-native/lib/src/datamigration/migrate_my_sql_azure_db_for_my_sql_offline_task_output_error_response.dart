// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

class const MigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse({
  /// Migration error
  required final pulumi.Input<ReportableExceptionResponse> error,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'ErrorOutput'.
  required final pulumi.Input<String> resultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            ReportableExceptionResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'id': id,
      'resultType': resultType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        ReportableExceptionResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
    );
  }
}
