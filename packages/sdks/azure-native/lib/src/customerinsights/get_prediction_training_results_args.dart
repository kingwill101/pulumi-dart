// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_prediction_training_results_args_doc}
/// Arguments for getPredictionTrainingResults.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_prediction_training_results_args_doc}
class const GetPredictionTrainingResultsArgs({
  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the Prediction.
  required final pulumi.Input<String> predictionName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': hubName,
      'predictionName': predictionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      predictionName: pulumi.decodeInput(
        map['predictionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
