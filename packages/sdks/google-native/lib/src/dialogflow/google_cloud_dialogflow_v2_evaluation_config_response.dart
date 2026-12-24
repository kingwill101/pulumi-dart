// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_evaluation_config_smart_compose_config_response.dart';
import 'google_cloud_dialogflow_v2_evaluation_config_smart_reply_config_response.dart';
import 'google_cloud_dialogflow_v2_input_dataset_response.dart';

/// The configuration for model evaluation.
class const GoogleCloudDialogflowV2EvaluationConfigResponse({
  /// Datasets used for evaluation.
  required final pulumi.Input<List<GoogleCloudDialogflowV2InputDatasetResponse>>
  datasets,

  /// Configuration for smart compose model evalution.
  required final pulumi.Input<
    GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfigResponse
  >
  smartComposeConfig,

  /// Configuration for smart reply model evalution.
  required final pulumi.Input<
    GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfigResponse
  >
  smartReplyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2InputDatasetResponse>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2InputDatasetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'smartComposeConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfigResponse,
            Map<String, dynamic>
          >(smartComposeConfig, (value) => value.toMap()),
      'smartReplyConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfigResponse,
            Map<String, dynamic>
          >(smartReplyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2InputDatasetResponse.fromMap,
        ),
      ),
      smartComposeConfig: pulumi.decodeObjectInput(
        map['smartComposeConfig'],
        GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfigResponse
            .fromMap,
      ),
      smartReplyConfig: pulumi.decodeObjectInput(
        map['smartReplyConfig'],
        GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfigResponse.fromMap,
      ),
    );
  }
}
