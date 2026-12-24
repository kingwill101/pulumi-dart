// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compound_assessment_properties.dart';

/// {@template pulumi_migrate_compound_assessment_operation_args_doc}
/// The set of arguments for CompoundAssessmentOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_compound_assessment_operation_args_doc}
class const CompoundAssessmentOperationArgs({
  /// Compound Assessment ARM name
  final pulumi.Input<String?>? compoundAssessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<CompoundAssessmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compoundAssessmentName': ?compoundAssessmentName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CompoundAssessmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compoundAssessmentName: pulumi.decodeOptionalInput(
        map['compoundAssessmentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CompoundAssessmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
