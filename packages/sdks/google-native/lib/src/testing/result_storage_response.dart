// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_storage_response.dart';
import 'tool_results_execution_response.dart';
import 'tool_results_history_response.dart';

/// Locations where the results of running the test are stored.
class const ResultStorageResponse({
  /// Required.
  required final pulumi.Input<GoogleCloudStorageResponse> googleCloudStorage,

  /// URL to the results in the Firebase Web Console.
  required final pulumi.Input<String> resultsUrl,

  /// The tool results execution that results are written to.
  required final pulumi.Input<ToolResultsExecutionResponse>
  toolResultsExecution,

  /// The tool results history that contains the tool results execution that results are written to. If not provided, the service will choose an appropriate value.
  required final pulumi.Input<ToolResultsHistoryResponse> toolResultsHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleCloudStorage':
          pulumi.Input.mapInputValue<
            GoogleCloudStorageResponse,
            Map<String, dynamic>
          >(googleCloudStorage, (value) => value.toMap()),
      'resultsUrl': resultsUrl,
      'toolResultsExecution':
          pulumi.Input.mapInputValue<
            ToolResultsExecutionResponse,
            Map<String, dynamic>
          >(toolResultsExecution, (value) => value.toMap()),
      'toolResultsHistory':
          pulumi.Input.mapInputValue<
            ToolResultsHistoryResponse,
            Map<String, dynamic>
          >(toolResultsHistory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleCloudStorage: pulumi.decodeObjectInput(
        map['googleCloudStorage'],
        GoogleCloudStorageResponse.fromMap,
      ),
      resultsUrl: pulumi.decodeInput(map['resultsUrl'], pulumi.decodeString),
      toolResultsExecution: pulumi.decodeObjectInput(
        map['toolResultsExecution'],
        ToolResultsExecutionResponse.fromMap,
      ),
      toolResultsHistory: pulumi.decodeObjectInput(
        map['toolResultsHistory'],
        ToolResultsHistoryResponse.fromMap,
      ),
    );
  }
}
