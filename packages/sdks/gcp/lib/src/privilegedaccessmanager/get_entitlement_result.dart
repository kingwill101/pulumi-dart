// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlement_additional_notification_target.dart';
import 'get_entitlement_approval_workflow.dart';
import 'get_entitlement_eligible_user.dart';
import 'get_entitlement_privileged_access.dart';
import 'get_entitlement_requester_justification_config.dart';

/// Result data returned by getEntitlement.
class const GetEntitlementResult({
  final List<GetEntitlementAdditionalNotificationTarget>?
  additionalNotificationTargets,
  final List<GetEntitlementApprovalWorkflow>? approvalWorkflows,
  final String? createTime,
  final String? deletionPolicy,
  final List<GetEntitlementEligibleUser>? eligibleUsers,
  final String? entitlementId,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? maxRequestDuration,
  final String? name,
  final String? parent,
  final List<GetEntitlementPrivilegedAccess>? privilegedAccesses,
  final List<GetEntitlementRequesterJustificationConfig>?
  requesterJustificationConfigs,
  final String? state,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalNotificationTargets': ?switch (additionalNotificationTargets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementAdditionalNotificationTarget,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'approvalWorkflows': ?switch (approvalWorkflows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementApprovalWorkflow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'eligibleUsers': ?switch (eligibleUsers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementEligibleUser,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'entitlementId': ?entitlementId,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'maxRequestDuration': ?maxRequestDuration,
      'name': ?name,
      'parent': ?parent,
      'privilegedAccesses': ?switch (privilegedAccesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementPrivilegedAccess,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'requesterJustificationConfigs': ?switch (requesterJustificationConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementRequesterJustificationConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalNotificationTargets: pulumi.decodeOptional(
        map['additionalNotificationTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementAdditionalNotificationTarget.fromMap,
        ),
      ),
      approvalWorkflows: pulumi.decodeOptional(
        map['approvalWorkflows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementApprovalWorkflow.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      eligibleUsers: pulumi.decodeOptional(
        map['eligibleUsers'],
        (value) =>
            pulumi.decodeObjectList(value, GetEntitlementEligibleUser.fromMap),
      ),
      entitlementId: pulumi.decodeOptional(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxRequestDuration: pulumi.decodeOptional(
        map['maxRequestDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      privilegedAccesses: pulumi.decodeOptional(
        map['privilegedAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementPrivilegedAccess.fromMap,
        ),
      ),
      requesterJustificationConfigs: pulumi.decodeOptional(
        map['requesterJustificationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementRequesterJustificationConfig.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
