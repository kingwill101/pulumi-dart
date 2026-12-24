// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_additional_notification_targets.dart';
import 'entitlement_approval_workflow.dart';
import 'entitlement_eligible_user.dart';
import 'entitlement_privileged_access.dart';
import 'entitlement_requester_justification_config.dart';

/// {@template pulumi_privilegedaccessmanager_entitlement_entitlement_args_doc}
/// The set of arguments for Entitlement.
/// {@endtemplate}
/// {@macro pulumi_privilegedaccessmanager_entitlement_entitlement_args_doc}
class const EntitlementArgs({
  /// AdditionalNotificationTargets includes email addresses to be notified.
  /// Structure is documented below.
  final pulumi.Input<EntitlementAdditionalNotificationTargets?>?
  additionalNotificationTargets,

  /// The approvals needed before access will be granted to a requester.
  /// No approvals will be needed if this field is null. Different types of approval workflows that can be used to gate privileged access granting.
  /// Structure is documented below.
  final pulumi.Input<EntitlementApprovalWorkflow?>? approvalWorkflow,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Who can create Grants using Entitlement. This list should contain at most one entry
  /// Structure is documented below.
  required final pulumi.Input<List<EntitlementEligibleUser>> eligibleUsers,

  /// The ID to use for this Entitlement. This will become the last part of the resource name.
  /// This value should be 4-63 characters, and valid characters are "[a-z]", "[0-9]", and "-". The first character should be from [a-z].
  /// This value should be unique among all other Entitlements under the specified `parent`.
  required final pulumi.Input<String> entitlementId,

  /// The region of the Entitlement resource.
  required final pulumi.Input<String> location,

  /// The maximum amount of time for which access would be granted for a request.
  /// A requester can choose to ask for access for less than this duration but never more.
  /// Format: calculate the time in seconds and concatenate it with 's' i.e. 2 hours = "7200s", 45 minutes = "2700s"
  required final pulumi.Input<String> maxRequestDuration,

  /// Format: projects/{project-id|project-number} or organizations/{organization-number} or folders/{folder-number}
  required final pulumi.Input<String> parent,

  /// Privileged access that this service can be used to gate.
  /// Structure is documented below.
  required final pulumi.Input<EntitlementPrivilegedAccess> privilegedAccess,

  /// Defines the ways in which a requester should provide the justification while requesting for access.
  /// Structure is documented below.
  required final pulumi.Input<EntitlementRequesterJustificationConfig>
  requesterJustificationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalNotificationTargets':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementAdditionalNotificationTargets,
            Map<String, dynamic>
          >(additionalNotificationTargets, (value) => value.toMap()),
      'approvalWorkflow':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementApprovalWorkflow,
            Map<String, dynamic>
          >(approvalWorkflow, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'eligibleUsers':
          pulumi.Input.mapInputValue<
            List<EntitlementEligibleUser>,
            List<Map<String, dynamic>>
          >(
            eligibleUsers,
            (value) =>
                pulumi.Input.encodeList<
                  EntitlementEligibleUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entitlementId': entitlementId,
      'location': location,
      'maxRequestDuration': maxRequestDuration,
      'parent': parent,
      'privilegedAccess':
          pulumi.Input.mapInputValue<
            EntitlementPrivilegedAccess,
            Map<String, dynamic>
          >(privilegedAccess, (value) => value.toMap()),
      'requesterJustificationConfig':
          pulumi.Input.mapInputValue<
            EntitlementRequesterJustificationConfig,
            Map<String, dynamic>
          >(requesterJustificationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalNotificationTargets: pulumi.decodeOptionalObjectInput(
        map['additionalNotificationTargets'],
        EntitlementAdditionalNotificationTargets.fromMap,
      ),
      approvalWorkflow: pulumi.decodeOptionalObjectInput(
        map['approvalWorkflow'],
        EntitlementApprovalWorkflow.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      eligibleUsers: pulumi.decodeInput(
        map['eligibleUsers'],
        (value) =>
            pulumi.decodeObjectList(value, EntitlementEligibleUser.fromMap),
      ),
      entitlementId: pulumi.decodeInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maxRequestDuration: pulumi.decodeInput(
        map['maxRequestDuration'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      privilegedAccess: pulumi.decodeObjectInput(
        map['privilegedAccess'],
        EntitlementPrivilegedAccess.fromMap,
      ),
      requesterJustificationConfig: pulumi.decodeObjectInput(
        map['requesterJustificationConfig'],
        EntitlementRequesterJustificationConfig.fromMap,
      ),
    );
  }
}
