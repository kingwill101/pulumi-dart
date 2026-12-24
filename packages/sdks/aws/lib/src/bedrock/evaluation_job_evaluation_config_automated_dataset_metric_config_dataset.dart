// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_dataset_metric_config_dataset_dataset_location.dart';

class const EvaluationJobEvaluationConfigAutomatedDatasetMetricConfigDataset({
  /// Location of a custom prompt dataset. See `datasetLocation` Block below.
  final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedDatasetMetricConfigDatasetDatasetLocation?
  >?
  datasetLocation,

  /// Name of a built-in prompt dataset, for example `Builtin.Bold`, or a label for a custom prompt dataset.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetLocation':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigAutomatedDatasetMetricConfigDatasetDatasetLocation,
            Map<String, dynamic>
          >(datasetLocation, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetLocation: pulumi.decodeOptionalObjectInput(
        map['datasetLocation'],
        EvaluationJobEvaluationConfigAutomatedDatasetMetricConfigDatasetDatasetLocation
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
