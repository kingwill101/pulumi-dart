// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result.dart';

class const AssetsExportJobRecentExecution({
  /// (Output)
  /// Completion time of the export.
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// Globally unique identifier of the execution.
  final pulumi.Input<String?>? executionId,

  /// (Output)
  /// Expiration time for the export and artifacts.
  final pulumi.Input<String?>? expireTime,

  /// (Output)
  /// Number of assets requested for export after resolving the requested
  /// filters.
  final pulumi.Input<int?>? requestedAssetCount,

  /// (Output)
  /// Contains the result of the assets export.
  /// Structure is documented below.
  final pulumi.Input<List<AssetsExportJobRecentExecutionResult>?>? results,

  /// (Output)
  /// Execution timestamp.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'executionId': ?executionId,
      'expireTime': ?expireTime,
      'requestedAssetCount': ?requestedAssetCount,
      'results':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResult>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      executionId: pulumi.decodeOptionalInput(
        map['executionId'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      requestedAssetCount: pulumi.decodeOptionalInput(
        map['requestedAssetCount'],
        pulumi.decodeInt,
      ),
      results: pulumi.decodeOptionalInput(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResult.fromMap,
        ),
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
