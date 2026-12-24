// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_level_resource.dart';

/// Definition of goal assignment property.
class const GoalAssignmentProperties({
  /// The type of goal assignment.
  required final pulumi.Input<dynamic> goalAssignmentType,

  /// Arm id of the goal template.
  required final pulumi.Input<String> goalTemplateId,

  /// List of service level resources.
  final pulumi.Input<List<ServiceLevelResource>?>? serviceLevelResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalAssignmentType': goalAssignmentType,
      'goalTemplateId': goalTemplateId,
      'serviceLevelResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLevelResource>,
            List<Map<String, dynamic>>
          >(
            serviceLevelResources,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceLevelResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalAssignmentType: pulumi.decodeInput(
        map['goalAssignmentType'],
        (value) => value,
      ),
      goalTemplateId: pulumi.decodeInput(
        map['goalTemplateId'],
        pulumi.decodeString,
      ),
      serviceLevelResources: pulumi.decodeOptionalInput(
        map['serviceLevelResources'],
        (value) => pulumi.decodeObjectList(value, ServiceLevelResource.fromMap),
      ),
    );
  }
}
