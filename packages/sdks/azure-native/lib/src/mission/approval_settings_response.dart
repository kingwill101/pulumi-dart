// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mandatory_approver_response.dart';

/// ApprovalSettings Properties
class const ApprovalSettingsResponse({
  /// Approval required for enclave connection creation (Required or NotRequired).
  final pulumi.Input<String?>? connectionCreation,

  /// Approval required for enclave connection deletion (Required or NotRequired).
  final pulumi.Input<String?>? connectionDeletion,

  /// Approval required for enclave connection update (Required or NotRequired).
  final pulumi.Input<String?>? connectionUpdate,

  /// Approval required for virtual enclave creation (Required or NotRequired).
  final pulumi.Input<String?>? enclaveCreation,

  /// Approval required for virtual enclave deletion (Required or NotRequired).
  final pulumi.Input<String?>? enclaveDeletion,

  /// Approval required for endpoint creation (Required or NotRequired).
  final pulumi.Input<String?>? endpointCreation,

  /// Approval required for endpoint deletion (Required or NotRequired).
  final pulumi.Input<String?>? endpointDeletion,

  /// Approval required for endpoint update (Required or NotRequired).
  final pulumi.Input<String?>? endpointUpdate,

  /// Approval required for toggling maintenance mode (Required or NotRequired).
  final pulumi.Input<String?>? maintenanceMode,

  /// List of mandatory approvers for the approval request
  final pulumi.Input<List<MandatoryApproverResponse>?>? mandatoryApprovers,

  /// Minimum number of approvers required for the approval request
  final pulumi.Input<double?>? minimumApproversRequired,

  /// Notification will be sent on any action taken (Approve/Reject) on an Approval Request
  final pulumi.Input<String?>? notificationOnApprovalAction,

  /// Notification will be sent on creation of an Approval Request
  final pulumi.Input<String?>? notificationOnApprovalCreation,

  /// Notification will be sent on deletion of an Approval Request
  final pulumi.Input<String?>? notificationOnApprovalDeletion,

  /// Approval required for deploying service catalog templates (Required or NotRequired).
  final pulumi.Input<String?>? serviceCatalogDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionCreation': ?connectionCreation,
      'connectionDeletion': ?connectionDeletion,
      'connectionUpdate': ?connectionUpdate,
      'enclaveCreation': ?enclaveCreation,
      'enclaveDeletion': ?enclaveDeletion,
      'endpointCreation': ?endpointCreation,
      'endpointDeletion': ?endpointDeletion,
      'endpointUpdate': ?endpointUpdate,
      'maintenanceMode': ?maintenanceMode,
      'mandatoryApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MandatoryApproverResponse>,
            List<Map<String, dynamic>>
          >(
            mandatoryApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  MandatoryApproverResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minimumApproversRequired': ?minimumApproversRequired,
      'notificationOnApprovalAction': ?notificationOnApprovalAction,
      'notificationOnApprovalCreation': ?notificationOnApprovalCreation,
      'notificationOnApprovalDeletion': ?notificationOnApprovalDeletion,
      'serviceCatalogDeployment': ?serviceCatalogDeployment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionCreation: pulumi.decodeOptionalInput(
        map['connectionCreation'],
        pulumi.decodeString,
      ),
      connectionDeletion: pulumi.decodeOptionalInput(
        map['connectionDeletion'],
        pulumi.decodeString,
      ),
      connectionUpdate: pulumi.decodeOptionalInput(
        map['connectionUpdate'],
        pulumi.decodeString,
      ),
      enclaveCreation: pulumi.decodeOptionalInput(
        map['enclaveCreation'],
        pulumi.decodeString,
      ),
      enclaveDeletion: pulumi.decodeOptionalInput(
        map['enclaveDeletion'],
        pulumi.decodeString,
      ),
      endpointCreation: pulumi.decodeOptionalInput(
        map['endpointCreation'],
        pulumi.decodeString,
      ),
      endpointDeletion: pulumi.decodeOptionalInput(
        map['endpointDeletion'],
        pulumi.decodeString,
      ),
      endpointUpdate: pulumi.decodeOptionalInput(
        map['endpointUpdate'],
        pulumi.decodeString,
      ),
      maintenanceMode: pulumi.decodeOptionalInput(
        map['maintenanceMode'],
        pulumi.decodeString,
      ),
      mandatoryApprovers: pulumi.decodeOptionalInput(
        map['mandatoryApprovers'],
        (value) =>
            pulumi.decodeObjectList(value, MandatoryApproverResponse.fromMap),
      ),
      minimumApproversRequired: pulumi.decodeOptionalInput(
        map['minimumApproversRequired'],
        pulumi.decodeNumber,
      ),
      notificationOnApprovalAction: pulumi.decodeOptionalInput(
        map['notificationOnApprovalAction'],
        pulumi.decodeString,
      ),
      notificationOnApprovalCreation: pulumi.decodeOptionalInput(
        map['notificationOnApprovalCreation'],
        pulumi.decodeString,
      ),
      notificationOnApprovalDeletion: pulumi.decodeOptionalInput(
        map['notificationOnApprovalDeletion'],
        pulumi.decodeString,
      ),
      serviceCatalogDeployment: pulumi.decodeOptionalInput(
        map['serviceCatalogDeployment'],
        pulumi.decodeString,
      ),
    );
  }
}
