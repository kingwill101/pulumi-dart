// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_response.dart';

/// ChildRollouts job composition
class const ChildRolloutJobsResponse({
  /// List of AdvanceChildRolloutJobs
  required final pulumi.Input<List<JobResponse>> advanceRolloutJobs,

  /// List of CreateChildRolloutJobs
  required final pulumi.Input<List<JobResponse>> createRolloutJobs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advanceRolloutJobs':
          pulumi.Input.mapInputValue<
            List<JobResponse>,
            List<Map<String, dynamic>>
          >(
            advanceRolloutJobs,
            (value) =>
                pulumi.Input.encodeList<JobResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createRolloutJobs':
          pulumi.Input.mapInputValue<
            List<JobResponse>,
            List<Map<String, dynamic>>
          >(
            createRolloutJobs,
            (value) =>
                pulumi.Input.encodeList<JobResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advanceRolloutJobs: pulumi.decodeInput(
        map['advanceRolloutJobs'],
        (value) => pulumi.decodeObjectList(value, JobResponse.fromMap),
      ),
      createRolloutJobs: pulumi.decodeInput(
        map['createRolloutJobs'],
        (value) => pulumi.decodeObjectList(value, JobResponse.fromMap),
      ),
    );
  }
}
