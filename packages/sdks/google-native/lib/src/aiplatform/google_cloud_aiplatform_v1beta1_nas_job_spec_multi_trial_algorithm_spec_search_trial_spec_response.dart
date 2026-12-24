// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_custom_job_spec_response.dart';

/// Represent spec for search trials.
class const GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpecResponse({
  /// The number of failed trials that need to be seen before failing the NasJob. If set to 0, Vertex AI decides how many trials must fail before the whole job fails.
  required final pulumi.Input<int> maxFailedTrialCount,

  /// The maximum number of trials to run in parallel.
  required final pulumi.Input<int> maxParallelTrialCount,

  /// The maximum number of Neural Architecture Search (NAS) trials to run.
  required final pulumi.Input<int> maxTrialCount,

  /// The spec of a search trial job. The same spec applies to all search trials.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1CustomJobSpecResponse>
  searchTrialJobSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxFailedTrialCount': maxFailedTrialCount,
      'maxParallelTrialCount': maxParallelTrialCount,
      'maxTrialCount': maxTrialCount,
      'searchTrialJobSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1CustomJobSpecResponse,
            Map<String, dynamic>
          >(searchTrialJobSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxFailedTrialCount: pulumi.decodeInput(
        map['maxFailedTrialCount'],
        pulumi.decodeInt,
      ),
      maxParallelTrialCount: pulumi.decodeInput(
        map['maxParallelTrialCount'],
        pulumi.decodeInt,
      ),
      maxTrialCount: pulumi.decodeInput(map['maxTrialCount'], pulumi.decodeInt),
      searchTrialJobSpec: pulumi.decodeObjectInput(
        map['searchTrialJobSpec'],
        GoogleCloudAiplatformV1beta1CustomJobSpecResponse.fromMap,
      ),
    );
  }
}
