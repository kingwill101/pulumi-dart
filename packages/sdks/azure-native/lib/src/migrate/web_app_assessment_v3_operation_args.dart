// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_app_assessment_v3_properties.dart';

/// {@template pulumi_migrate_web_app_assessment_v3_operation_args_doc}
/// The set of arguments for WebAppAssessmentV3Operation.
/// {@endtemplate}
/// {@macro pulumi_migrate_web_app_assessment_v3_operation_args_doc}
class const WebAppAssessmentV3OperationArgs({
  /// WebApp Assessment ARM name
  final pulumi.Input<String?>? assessmentName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<WebAppAssessmentV3Properties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppAssessmentV3Properties,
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
        WebAppAssessmentV3Properties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
