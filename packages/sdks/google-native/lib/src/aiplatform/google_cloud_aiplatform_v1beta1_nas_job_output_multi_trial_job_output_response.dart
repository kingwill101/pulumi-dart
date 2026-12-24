// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_nas_trial_response.dart';

/// The output of a multi-trial Neural Architecture Search (NAS) jobs.
class const GoogleCloudAiplatformV1beta1NasJobOutputMultiTrialJobOutputResponse({
  /// List of NasTrials that were started as part of search stage.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1NasTrialResponse>
  >
  searchTrials,

  /// List of NasTrials that were started as part of train stage.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1NasTrialResponse>
  >
  trainTrials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchTrials':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1NasTrialResponse>,
            List<Map<String, dynamic>>
          >(
            searchTrials,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1NasTrialResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trainTrials':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1NasTrialResponse>,
            List<Map<String, dynamic>>
          >(
            trainTrials,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1NasTrialResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchTrials: pulumi.decodeInput(
        map['searchTrials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1NasTrialResponse.fromMap,
        ),
      ),
      trainTrials: pulumi.decodeInput(
        map['trainTrials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1NasTrialResponse.fromMap,
        ),
      ),
    );
  }
}
