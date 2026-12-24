// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_assessment_v3_properties.dart';

/// {@template pulumi_migrate_sql_assessment_v3_operation_args_doc}
/// The set of arguments for SqlAssessmentV3Operation.
/// {@endtemplate}
/// {@macro pulumi_migrate_sql_assessment_v3_operation_args_doc}
class const SqlAssessmentV3OperationArgs({
  /// SQL Assessment arm name.
  final pulumi.Input<String?>? assessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<SqlAssessmentV3Properties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SqlAssessmentV3Properties,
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
        SqlAssessmentV3Properties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
