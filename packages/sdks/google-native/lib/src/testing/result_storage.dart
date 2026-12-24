// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_storage.dart';
import 'tool_results_history.dart';

/// Locations where the results of running the test are stored.
class const ResultStorage({
  /// Required.
  required final pulumi.Input<GoogleCloudStorage> googleCloudStorage,

  /// The tool results history that contains the tool results execution that results are written to. If not provided, the service will choose an appropriate value.
  final pulumi.Input<ToolResultsHistory?>? toolResultsHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleCloudStorage':
          pulumi.Input.mapInputValue<GoogleCloudStorage, Map<String, dynamic>>(
            googleCloudStorage,
            (value) => value.toMap(),
          ),
      'toolResultsHistory':
          ?pulumi.Input.mapOptionalInputValue<
            ToolResultsHistory,
            Map<String, dynamic>
          >(toolResultsHistory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleCloudStorage: pulumi.decodeObjectInput(
        map['googleCloudStorage'],
        GoogleCloudStorage.fromMap,
      ),
      toolResultsHistory: pulumi.decodeOptionalObjectInput(
        map['toolResultsHistory'],
        ToolResultsHistory.fromMap,
      ),
    );
  }
}
