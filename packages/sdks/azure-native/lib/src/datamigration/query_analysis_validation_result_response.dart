// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_execution_result_response.dart';
import 'validation_error_response.dart';

/// Results for query analysis comparison between the source and target
class const QueryAnalysisValidationResultResponse({
  /// List of queries executed and it's execution results in source and target
  final pulumi.Input<QueryExecutionResultResponse?>? queryResults,

  /// Errors that are part of the execution
  final pulumi.Input<ValidationErrorResponse?>? validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryResults':
          ?pulumi.Input.mapOptionalInputValue<
            QueryExecutionResultResponse,
            Map<String, dynamic>
          >(queryResults, (value) => value.toMap()),
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationErrorResponse,
            Map<String, dynamic>
          >(validationErrors, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryResults: pulumi.decodeOptionalObjectInput(
        map['queryResults'],
        QueryExecutionResultResponse.fromMap,
      ),
      validationErrors: pulumi.decodeOptionalObjectInput(
        map['validationErrors'],
        ValidationErrorResponse.fromMap,
      ),
    );
  }
}
