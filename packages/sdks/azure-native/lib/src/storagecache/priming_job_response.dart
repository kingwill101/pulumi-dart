// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A priming job instance.
class const PrimingJobResponse({
  /// The job details or error information if any.
  required final pulumi.Input<String> primingJobDetails,

  /// The unique identifier of the priming job.
  required final pulumi.Input<String> primingJobId,

  /// The priming job name.
  required final pulumi.Input<String> primingJobName,

  /// The current progress of the priming job, as a percentage.
  required final pulumi.Input<double> primingJobPercentComplete,

  /// The state of the priming operation.
  required final pulumi.Input<String> primingJobState,

  /// The status code of the priming job.
  required final pulumi.Input<String> primingJobStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primingJobDetails': primingJobDetails,
      'primingJobId': primingJobId,
      'primingJobName': primingJobName,
      'primingJobPercentComplete': primingJobPercentComplete,
      'primingJobState': primingJobState,
      'primingJobStatus': primingJobStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primingJobDetails: pulumi.decodeInput(
        map['primingJobDetails'],
        pulumi.decodeString,
      ),
      primingJobId: pulumi.decodeInput(
        map['primingJobId'],
        pulumi.decodeString,
      ),
      primingJobName: pulumi.decodeInput(
        map['primingJobName'],
        pulumi.decodeString,
      ),
      primingJobPercentComplete: pulumi.decodeInput(
        map['primingJobPercentComplete'],
        pulumi.decodeNumber,
      ),
      primingJobState: pulumi.decodeInput(
        map['primingJobState'],
        pulumi.decodeString,
      ),
      primingJobStatus: pulumi.decodeInput(
        map['primingJobStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
