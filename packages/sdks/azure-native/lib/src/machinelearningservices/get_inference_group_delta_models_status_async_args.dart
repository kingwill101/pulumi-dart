// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_inference_group_delta_models_status_async_args_doc}
/// Arguments for getInferenceGroupDeltaModelsStatusAsync.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_inference_group_delta_models_status_async_args_doc}
class const GetInferenceGroupDeltaModelsStatusAsyncArgs({
  /// Gets or sets collection of delta models to retrieve status for.
  final pulumi.Input<List<String>?>? deltaModels,

  /// InferenceGroup name.
  required final pulumi.Input<String> groupName,

  /// InferencePool name.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets target base model.
  final pulumi.Input<String?>? targetBaseModel,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deltaModels': ?deltaModels,
      'groupName': groupName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'targetBaseModel': ?targetBaseModel,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deltaModels: pulumi.decodeOptionalInput(
        map['deltaModels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetBaseModel: pulumi.decodeOptionalInput(
        map['targetBaseModel'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
