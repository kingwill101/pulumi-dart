// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_create_request_parameters.dart';
import 'dataset_create_request_registration.dart';
import 'dataset_create_request_time_series.dart';

/// {@template pulumi_machinelearningservices_machine_learning_dataset_args_doc}
/// The set of arguments for MachineLearningDataset.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_machine_learning_dataset_args_doc}
class MachineLearningDatasetArgs {
  /// The Dataset name.
  final pulumi.Input<String?>? datasetName;

  /// Specifies dataset type.
  final pulumi.Input<dynamic> datasetType;
  final pulumi.Input<DatasetCreateRequestParameters> parameters;
  final pulumi.Input<DatasetCreateRequestRegistration> registration;

  /// Name of the resource group in which workspace is located.
  final pulumi.Input<String> resourceGroupName;

  /// Skip validation that ensures data can be loaded from the dataset before registration.
  final pulumi.Input<bool?>? skipValidation;
  final pulumi.Input<DatasetCreateRequestTimeSeries?>? timeSeries;

  /// Name of Azure Machine Learning workspace.
  final pulumi.Input<String> workspaceName;

  /// Creates a new [MachineLearningDatasetArgs].
  /// [datasetName] The Dataset name.
  /// [datasetType] Specifies dataset type.
  /// [parameters] Required.
  /// [registration] Required.
  /// [resourceGroupName] Name of the resource group in which workspace is located.
  /// [skipValidation] Skip validation that ensures data can be loaded from the dataset before registration.
  /// [timeSeries] Optional.
  /// [workspaceName] Name of Azure Machine Learning workspace.
  new({
    this.datasetName,
    required this.datasetType,
    required this.parameters,
    required this.registration,
    required this.resourceGroupName,
    pulumi.Input<bool?>? skipValidation,
    this.timeSeries,
    required this.workspaceName,
  }) : skipValidation = skipValidation ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': ?datasetName,
      'datasetType': datasetType,
      'parameters':
          pulumi.Input.mapInputValue<
            DatasetCreateRequestParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'registration':
          pulumi.Input.mapInputValue<
            DatasetCreateRequestRegistration,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'skipValidation': ?skipValidation,
      'timeSeries':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCreateRequestTimeSeries,
            Map<String, dynamic>
          >(timeSeries, (value) => value.toMap()),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeOptionalInput(
        map['datasetName'],
        pulumi.decodeString,
      ),
      datasetType: pulumi.decodeInput(map['datasetType'], (value) => value),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        DatasetCreateRequestParameters.fromMap,
      ),
      registration: pulumi.decodeObjectInput(
        map['registration'],
        DatasetCreateRequestRegistration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipValidation: pulumi.decodeOptionalInput(
        map['skipValidation'],
        pulumi.decodeBool,
      ),
      timeSeries: pulumi.decodeOptionalObjectInput(
        map['timeSeries'],
        DatasetCreateRequestTimeSeries.fromMap,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
