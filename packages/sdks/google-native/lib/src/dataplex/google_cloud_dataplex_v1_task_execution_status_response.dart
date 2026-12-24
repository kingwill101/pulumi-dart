// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_job_response.dart';

/// Status of the task execution (e.g. Jobs).
class const GoogleCloudDataplexV1TaskExecutionStatusResponse({
  /// latest job execution
  required final pulumi.Input<GoogleCloudDataplexV1JobResponse> latestJob,

  /// Last update time of the status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestJob':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1JobResponse,
            Map<String, dynamic>
          >(latestJob, (value) => value.toMap()),
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestJob: pulumi.decodeObjectInput(
        map['latestJob'],
        GoogleCloudDataplexV1JobResponse.fromMap,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
