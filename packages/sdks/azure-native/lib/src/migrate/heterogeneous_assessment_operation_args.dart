// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'heterogeneous_assessment_properties.dart';

/// {@template pulumi_migrate_heterogeneous_assessment_operation_args_doc}
/// The set of arguments for HeterogeneousAssessmentOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_heterogeneous_assessment_operation_args_doc}
class const HeterogeneousAssessmentOperationArgs({
  /// Heterogeneous Assessment ARM name
  final pulumi.Input<String?>? assessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<HeterogeneousAssessmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HeterogeneousAssessmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HeterogeneousAssessmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
