// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_heterogeneous_assessment_operation_args_doc}
/// Arguments for getHeterogeneousAssessmentOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_heterogeneous_assessment_operation_args_doc}
class const GetHeterogeneousAssessmentOperationArgs({
  /// Heterogeneous Assessment ARM name
  required final pulumi.Input<String> assessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': assessmentName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
