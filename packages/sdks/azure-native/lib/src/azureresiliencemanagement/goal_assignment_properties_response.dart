// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'service_level_resource_response.dart';

/// Definition of goal assignment property.
class const GoalAssignmentPropertiesResponse({
  /// Details of any errors encountered during the operation.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// The type of goal assignment.
  required final pulumi.Input<String> goalAssignmentType,

  /// Arm id of the goal template.
  required final pulumi.Input<String> goalTemplateId,

  /// Provisioning state
  required final pulumi.Input<String> provisioningState,

  /// List of service level resources.
  final pulumi.Input<List<ServiceLevelResourceResponse>?>?
  serviceLevelResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'goalAssignmentType': goalAssignmentType,
      'goalTemplateId': goalTemplateId,
      'provisioningState': provisioningState,
      'serviceLevelResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLevelResourceResponse>,
            List<Map<String, dynamic>>
          >(
            serviceLevelResources,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceLevelResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      goalAssignmentType: pulumi.decodeInput(
        map['goalAssignmentType'],
        pulumi.decodeString,
      ),
      goalTemplateId: pulumi.decodeInput(
        map['goalTemplateId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceLevelResources: pulumi.decodeOptionalInput(
        map['serviceLevelResources'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceLevelResourceResponse.fromMap,
        ),
      ),
    );
  }
}
