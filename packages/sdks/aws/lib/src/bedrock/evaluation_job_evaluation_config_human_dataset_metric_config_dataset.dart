// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_human_dataset_metric_config_dataset_dataset_location.dart';

class const EvaluationJobEvaluationConfigHumanDatasetMetricConfigDataset({
  /// Location of a custom prompt dataset. See `datasetLocation` Block below.
  final pulumi.Input<
    EvaluationJobEvaluationConfigHumanDatasetMetricConfigDatasetDatasetLocation?
  >?
  datasetLocation,

  /// Name of a built-in prompt dataset, for example `Builtin.Bold`, or a label for a custom prompt dataset.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetLocation':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigHumanDatasetMetricConfigDatasetDatasetLocation,
            Map<String, dynamic>
          >(datasetLocation, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetLocation: pulumi.decodeOptionalObjectInput(
        map['datasetLocation'],
        EvaluationJobEvaluationConfigHumanDatasetMetricConfigDatasetDatasetLocation
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
