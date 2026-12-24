// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_execution_details_properties_response_run_information.dart';

/// Result data returned by getExperimentExecutionDetails.
class const GetExperimentExecutionDetailsResult({
  /// The reason why the execution failed.
  final String? failureReason,

  /// String of the fully qualified resource ID.
  final String? id,

  /// String that represents the last action date time.
  final String? lastActionAt,

  /// String of the resource name.
  final String? name,

  /// The information of the experiment run.
  final ExperimentExecutionDetailsPropertiesResponseRunInformation?
  runInformation,

  /// String that represents the start date time.
  final String? startedAt,

  /// The status of the execution.
  final String? status,

  /// String that represents the stop date time.
  final String? stoppedAt,

  /// String of the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'id': ?id,
      'lastActionAt': ?lastActionAt,
      'name': ?name,
      'runInformation': ?runInformation?.toMap(),
      'startedAt': ?startedAt,
      'status': ?status,
      'stoppedAt': ?stoppedAt,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastActionAt: pulumi.decodeOptional(
        map['lastActionAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      runInformation: pulumi.decodeNullableObject(
        map['runInformation'],
        ExperimentExecutionDetailsPropertiesResponseRunInformation.fromMap,
      ),
      startedAt: pulumi.decodeOptional(map['startedAt'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      stoppedAt: pulumi.decodeOptional(map['stoppedAt'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
