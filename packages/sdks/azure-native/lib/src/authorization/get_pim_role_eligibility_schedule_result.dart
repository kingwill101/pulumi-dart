// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expanded_properties_response.dart';
import 'role_eligibility_schedule_request_properties_response_schedule_info.dart';
import 'role_eligibility_schedule_request_properties_response_ticket_info.dart';

/// Result data returned by getPimRoleEligibilitySchedule.
class const GetPimRoleEligibilityScheduleResult({
  /// The approvalId of the role eligibility schedule request.
  final String? approvalId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final String? condition,

  /// Version of the condition. Currently accepted value is '2.0'
  final String? conditionVersion,

  /// DateTime when role eligibility schedule request was created
  final String? createdOn,

  /// Additional properties of principal, scope and role definition
  final ExpandedPropertiesResponse? expandedProperties,

  /// The role eligibility schedule request ID.
  final String? id,

  /// Justification for the role eligibility
  final String? justification,

  /// The role eligibility schedule request name.
  final String? name,

  /// The principal ID.
  final String? principalId,

  /// The principal type of the assigned principal ID.
  final String? principalType,

  /// The type of the role assignment schedule request. Eg: SelfActivate, AdminAssign etc
  final String? requestType,

  /// Id of the user who created this request
  final String? requestorId,

  /// The role definition ID.
  final String? roleDefinitionId,

  /// Schedule info of the role eligibility schedule
  final RoleEligibilityScheduleRequestPropertiesResponseScheduleInfo?
  scheduleInfo,

  /// The role eligibility schedule request scope.
  final String? scope,

  /// The status of the role eligibility schedule request.
  final String? status,

  /// The resultant role eligibility schedule id or the role eligibility schedule id being updated
  final String? targetRoleEligibilityScheduleId,

  /// The role eligibility schedule instance id being updated
  final String? targetRoleEligibilityScheduleInstanceId,

  /// Ticket Info of the role eligibility
  final RoleEligibilityScheduleRequestPropertiesResponseTicketInfo? ticketInfo,

  /// The role eligibility schedule request type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalId': ?approvalId,
      'azureApiVersion': ?azureApiVersion,
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'createdOn': ?createdOn,
      'expandedProperties': ?expandedProperties?.toMap(),
      'id': ?id,
      'justification': ?justification,
      'name': ?name,
      'principalId': ?principalId,
      'principalType': ?principalType,
      'requestType': ?requestType,
      'requestorId': ?requestorId,
      'roleDefinitionId': ?roleDefinitionId,
      'scheduleInfo': ?scheduleInfo?.toMap(),
      'scope': ?scope,
      'status': ?status,
      'targetRoleEligibilityScheduleId': ?targetRoleEligibilityScheduleId,
      'targetRoleEligibilityScheduleInstanceId':
          ?targetRoleEligibilityScheduleInstanceId,
      'ticketInfo': ?ticketInfo?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalId: pulumi.decodeOptional(map['approvalId'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeOptional(map['condition'], pulumi.decodeString),
      conditionVersion: pulumi.decodeOptional(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      expandedProperties: pulumi.decodeNullableObject(
        map['expandedProperties'],
        ExpandedPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      justification: pulumi.decodeOptional(
        map['justification'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptional(
        map['principalType'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeOptional(
        map['requestType'],
        pulumi.decodeString,
      ),
      requestorId: pulumi.decodeOptional(
        map['requestorId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scheduleInfo: pulumi.decodeNullableObject(
        map['scheduleInfo'],
        RoleEligibilityScheduleRequestPropertiesResponseScheduleInfo.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      targetRoleEligibilityScheduleId: pulumi.decodeOptional(
        map['targetRoleEligibilityScheduleId'],
        pulumi.decodeString,
      ),
      targetRoleEligibilityScheduleInstanceId: pulumi.decodeOptional(
        map['targetRoleEligibilityScheduleInstanceId'],
        pulumi.decodeString,
      ),
      ticketInfo: pulumi.decodeNullableObject(
        map['ticketInfo'],
        RoleEligibilityScheduleRequestPropertiesResponseTicketInfo.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
