// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksassessment_settings.dart';
import 'assessment_scope_parameters.dart';

/// {@template pulumi_migrate_aks_assessment_operation_args_doc}
/// The set of arguments for AksAssessmentOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_aks_assessment_operation_args_doc}
class const AksAssessmentOperationArgs({
  /// AKS Assessment Name.
  final pulumi.Input<String?>? assessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets scope parameters to identify inventory items for assessment.
  final pulumi.Input<AssessmentScopeParameters?>? scope,

  /// Gets or sets AKS Assessment Settings.
  required final pulumi.Input<AKSAssessmentSettings> settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentScopeParameters,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'settings':
          pulumi.Input.mapInputValue<
            AKSAssessmentSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        AssessmentScopeParameters.fromMap,
      ),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        AKSAssessmentSettings.fromMap,
      ),
    );
  }
}
