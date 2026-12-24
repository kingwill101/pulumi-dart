// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_delay_details_response.dart';

/// Job stages.
class const JobStagesResponse({
  /// Delay information for the job stages.
  required final pulumi.Input<List<JobDelayDetailsResponse>> delayInformation,

  /// Display name of the job stage.
  required final pulumi.Input<String> displayName,

  /// Job Stage Details
  required final pulumi.Input<dynamic> jobStageDetails,

  /// Name of the job stage.
  required final pulumi.Input<String> stageName,

  /// Status of the job stage.
  required final pulumi.Input<String> stageStatus,

  /// Time for the job stage in UTC ISO 8601 format.
  required final pulumi.Input<String> stageTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delayInformation':
          pulumi.Input.mapInputValue<
            List<JobDelayDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            delayInformation,
            (value) =>
                pulumi.Input.encodeList<
                  JobDelayDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': displayName,
      'jobStageDetails': jobStageDetails,
      'stageName': stageName,
      'stageStatus': stageStatus,
      'stageTime': stageTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delayInformation: pulumi.decodeInput(
        map['delayInformation'],
        (value) =>
            pulumi.decodeObjectList(value, JobDelayDetailsResponse.fromMap),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      jobStageDetails: pulumi.decodeInput(
        map['jobStageDetails'],
        (value) => value,
      ),
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
      stageStatus: pulumi.decodeInput(map['stageStatus'], pulumi.decodeString),
      stageTime: pulumi.decodeInput(map['stageTime'], pulumi.decodeString),
    );
  }
}
