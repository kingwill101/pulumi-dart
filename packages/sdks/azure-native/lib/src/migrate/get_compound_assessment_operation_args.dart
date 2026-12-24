// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_compound_assessment_operation_args_doc}
/// Arguments for getCompoundAssessmentOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_compound_assessment_operation_args_doc}
class const GetCompoundAssessmentOperationArgs({
  /// Compound Assessment ARM name
  required final pulumi.Input<String> compoundAssessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compoundAssessmentName': compoundAssessmentName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compoundAssessmentName: pulumi.decodeInput(
        map['compoundAssessmentName'],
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
