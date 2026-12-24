// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_groups_operation_args_doc}
/// The set of arguments for GroupsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_groups_operation_args_doc}
class const GroupsOperationArgs({
  /// Group ARM name
  final pulumi.Input<String?>? groupName,

  /// The type of group.
  final pulumi.Input<dynamic>? groupType,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of assessment types supported on this group.
  final pulumi.Input<List<dynamic>?>? supportedAssessmentTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': ?groupName,
      'groupType': ?groupType,
      'projectName': projectName,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'supportedAssessmentTypes': ?supportedAssessmentTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptionalInput(map['groupType'], (value) => value),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supportedAssessmentTypes: pulumi.decodeOptionalInput(
        map['supportedAssessmentTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
