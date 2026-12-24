// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_machine_learning_dataset_args_doc}
/// Arguments for getMachineLearningDataset.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_machine_learning_dataset_args_doc}
class const GetMachineLearningDatasetArgs({
  /// The Dataset name.
  required final pulumi.Input<String> datasetName,

  /// Name of the resource group in which workspace is located.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': datasetName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeInput(map['datasetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
