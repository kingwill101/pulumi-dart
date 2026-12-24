// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_evaluation_config_smart_compose_config.dart';
import 'google_cloud_dialogflow_v2_evaluation_config_smart_reply_config.dart';
import 'google_cloud_dialogflow_v2_input_dataset.dart';

/// The configuration for model evaluation.
class const GoogleCloudDialogflowV2EvaluationConfig({
  /// Datasets used for evaluation.
  required final pulumi.Input<List<GoogleCloudDialogflowV2InputDataset>>
  datasets,

  /// Configuration for smart compose model evalution.
  final pulumi.Input<
    GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfig?
  >?
  smartComposeConfig,

  /// Configuration for smart reply model evalution.
  final pulumi.Input<GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfig?>?
  smartReplyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2InputDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2InputDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'smartComposeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfig,
            Map<String, dynamic>
          >(smartComposeConfig, (value) => value.toMap()),
      'smartReplyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfig,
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
          GoogleCloudDialogflowV2InputDataset.fromMap,
        ),
      ),
      smartComposeConfig: pulumi.decodeOptionalObjectInput(
        map['smartComposeConfig'],
        GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfig.fromMap,
      ),
      smartReplyConfig: pulumi.decodeOptionalObjectInput(
        map['smartReplyConfig'],
        GoogleCloudDialogflowV2EvaluationConfigSmartReplyConfig.fromMap,
      ),
    );
  }
}
