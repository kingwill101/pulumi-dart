// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_insights_dataset_config_get_insights_dataset_config_args_doc}
/// Arguments for getInsightsDatasetConfig.
/// {@endtemplate}
/// {@macro pulumi_storage_get_insights_dataset_config_get_insights_dataset_config_args_doc}
class const GetInsightsDatasetConfigArgs({
  /// The user-defined ID of the DatasetConfig
  required final pulumi.Input<String> datasetConfigId,

  /// The location of the Dataset Config.
  required final pulumi.Input<String> location,

  /// The name of the GCP project in which dataset config exists. Can be configured through config as well.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetConfigId': datasetConfigId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetConfigId: pulumi.decodeInput(
        map['datasetConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
