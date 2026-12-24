// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_properties.dart';

/// {@template pulumi_migrate_assessment_args_doc}
/// The set of arguments for Assessment.
/// {@endtemplate}
/// {@macro pulumi_migrate_assessment_args_doc}
class const AssessmentArgs({
  /// Unique name of an assessment within a project.
  final pulumi.Input<String?>? assessmentName,

  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Unique name of a group within a project.
  required final pulumi.Input<String> groupName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Properties of the assessment.
  required final pulumi.Input<AssessmentProperties> properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'eTag': ?eTag,
      'groupName': groupName,
      'projectName': projectName,
      'properties':
          pulumi.Input.mapInputValue<
            AssessmentProperties,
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
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AssessmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
