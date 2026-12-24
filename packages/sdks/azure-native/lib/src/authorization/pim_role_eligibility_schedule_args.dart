// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_eligibility_schedule_request_properties_schedule_info.dart';
import 'role_eligibility_schedule_request_properties_ticket_info.dart';

/// {@template pulumi_authorization_pim_role_eligibility_schedule_args_doc}
/// The set of arguments for PimRoleEligibilitySchedule.
/// {@endtemplate}
/// {@macro pulumi_authorization_pim_role_eligibility_schedule_args_doc}
class const PimRoleEligibilityScheduleArgs({
  /// The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final pulumi.Input<String?>? condition,

  /// Version of the condition. Currently accepted value is '2.0'
  final pulumi.Input<String?>? conditionVersion,

  /// Justification for the role eligibility
  final pulumi.Input<String?>? justification,

  /// The principal ID.
  required final pulumi.Input<String> principalId,

  /// The role definition ID.
  required final pulumi.Input<String> roleDefinitionId,

  /// Schedule info of the role eligibility schedule
  final pulumi.Input<RoleEligibilityScheduleRequestPropertiesScheduleInfo?>?
  scheduleInfo,

  /// The scope of the role eligibility schedule request to create. The scope can be any REST resource instance. For example, use '/subscriptions/{subscription-id}/' for a subscription, '/subscriptions/{subscription-id}/resourceGroups/{resource-group-name}' for a resource group, and '/subscriptions/{subscription-id}/resourceGroups/{resource-group-name}/providers/{resource-provider}/{resource-type}/{resource-name}' for a resource.
  required final pulumi.Input<String> scope,

  /// The resultant role eligibility schedule id or the role eligibility schedule id being updated
  final pulumi.Input<String?>? targetRoleEligibilityScheduleId,

  /// The role eligibility schedule instance id being updated
  final pulumi.Input<String?>? targetRoleEligibilityScheduleInstanceId,

  /// Ticket Info of the role eligibility
  final pulumi.Input<RoleEligibilityScheduleRequestPropertiesTicketInfo?>?
  ticketInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'justification': ?justification,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
      'scheduleInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RoleEligibilityScheduleRequestPropertiesScheduleInfo,
            Map<String, dynamic>
          >(scheduleInfo, (value) => value.toMap()),
      'scope': scope,
      'targetRoleEligibilityScheduleId': ?targetRoleEligibilityScheduleId,
      'targetRoleEligibilityScheduleInstanceId':
          ?targetRoleEligibilityScheduleInstanceId,
      'ticketInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RoleEligibilityScheduleRequestPropertiesTicketInfo,
            Map<String, dynamic>
          >(ticketInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      conditionVersion: pulumi.decodeOptionalInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scheduleInfo: pulumi.decodeOptionalObjectInput(
        map['scheduleInfo'],
        RoleEligibilityScheduleRequestPropertiesScheduleInfo.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      targetRoleEligibilityScheduleId: pulumi.decodeOptionalInput(
        map['targetRoleEligibilityScheduleId'],
        pulumi.decodeString,
      ),
      targetRoleEligibilityScheduleInstanceId: pulumi.decodeOptionalInput(
        map['targetRoleEligibilityScheduleInstanceId'],
        pulumi.decodeString,
      ),
      ticketInfo: pulumi.decodeOptionalObjectInput(
        map['ticketInfo'],
        RoleEligibilityScheduleRequestPropertiesTicketInfo.fromMap,
      ),
    );
  }
}
