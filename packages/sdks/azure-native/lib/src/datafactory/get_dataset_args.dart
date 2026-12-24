// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_dataset_args_doc}
/// Arguments for getDataset.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_dataset_args_doc}
class const GetDatasetArgs({
  /// The dataset name.
  required final pulumi.Input<String> datasetName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': datasetName,
      'factoryName': factoryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeInput(map['datasetName'], pulumi.decodeString),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
