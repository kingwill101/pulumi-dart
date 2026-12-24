// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job.dart';

/// {@template pulumi_machinelearningservices_labeling_job_args_doc}
/// The set of arguments for LabelingJob.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_labeling_job_args_doc}
class const LabelingJobArgs({
  /// The name and identifier for the LabelingJob.
  final pulumi.Input<String?>? id,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<LabelingJob> labelingJobProperties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labelingJobProperties':
          pulumi.Input.mapInputValue<LabelingJob, Map<String, dynamic>>(
            labelingJobProperties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      labelingJobProperties: pulumi.decodeObjectInput(
        map['labelingJobProperties'],
        LabelingJob.fromMap,
      ),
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
