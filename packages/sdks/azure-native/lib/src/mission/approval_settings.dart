// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mandatory_approver.dart';

/// ApprovalSettings Properties
class const ApprovalSettings({
  /// Approval required for enclave connection creation (Required or NotRequired).
  final pulumi.Input<dynamic>? connectionCreation,

  /// Approval required for enclave connection deletion (Required or NotRequired).
  final pulumi.Input<dynamic>? connectionDeletion,

  /// Approval required for enclave connection update (Required or NotRequired).
  final pulumi.Input<dynamic>? connectionUpdate,

  /// Approval required for virtual enclave creation (Required or NotRequired).
  final pulumi.Input<dynamic>? enclaveCreation,

  /// Approval required for virtual enclave deletion (Required or NotRequired).
  final pulumi.Input<dynamic>? enclaveDeletion,

  /// Approval required for endpoint creation (Required or NotRequired).
  final pulumi.Input<dynamic>? endpointCreation,

  /// Approval required for endpoint deletion (Required or NotRequired).
  final pulumi.Input<dynamic>? endpointDeletion,

  /// Approval required for endpoint update (Required or NotRequired).
  final pulumi.Input<dynamic>? endpointUpdate,

  /// Approval required for toggling maintenance mode (Required or NotRequired).
  final pulumi.Input<dynamic>? maintenanceMode,

  /// List of mandatory approvers for the approval request
  final pulumi.Input<List<MandatoryApprover>?>? mandatoryApprovers,

  /// Minimum number of approvers required for the approval request
  final pulumi.Input<double?>? minimumApproversRequired,

  /// Notification will be sent on any action taken (Approve/Reject) on an Approval Request
  final pulumi.Input<dynamic>? notificationOnApprovalAction,

  /// Notification will be sent on creation of an Approval Request
  final pulumi.Input<dynamic>? notificationOnApprovalCreation,

  /// Notification will be sent on deletion of an Approval Request
  final pulumi.Input<dynamic>? notificationOnApprovalDeletion,

  /// Approval required for deploying service catalog templates (Required or NotRequired).
  final pulumi.Input<dynamic>? serviceCatalogDeployment,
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
            List<MandatoryApprover>,
            List<Map<String, dynamic>>
          >(
            mandatoryApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  MandatoryApprover,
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
        (value) => value,
      ),
      connectionDeletion: pulumi.decodeOptionalInput(
        map['connectionDeletion'],
        (value) => value,
      ),
      connectionUpdate: pulumi.decodeOptionalInput(
        map['connectionUpdate'],
        (value) => value,
      ),
      enclaveCreation: pulumi.decodeOptionalInput(
        map['enclaveCreation'],
        (value) => value,
      ),
      enclaveDeletion: pulumi.decodeOptionalInput(
        map['enclaveDeletion'],
        (value) => value,
      ),
      endpointCreation: pulumi.decodeOptionalInput(
        map['endpointCreation'],
        (value) => value,
      ),
      endpointDeletion: pulumi.decodeOptionalInput(
        map['endpointDeletion'],
        (value) => value,
      ),
      endpointUpdate: pulumi.decodeOptionalInput(
        map['endpointUpdate'],
        (value) => value,
      ),
      maintenanceMode: pulumi.decodeOptionalInput(
        map['maintenanceMode'],
        (value) => value,
      ),
      mandatoryApprovers: pulumi.decodeOptionalInput(
        map['mandatoryApprovers'],
        (value) => pulumi.decodeObjectList(value, MandatoryApprover.fromMap),
      ),
      minimumApproversRequired: pulumi.decodeOptionalInput(
        map['minimumApproversRequired'],
        pulumi.decodeNumber,
      ),
      notificationOnApprovalAction: pulumi.decodeOptionalInput(
        map['notificationOnApprovalAction'],
        (value) => value,
      ),
      notificationOnApprovalCreation: pulumi.decodeOptionalInput(
        map['notificationOnApprovalCreation'],
        (value) => value,
      ),
      notificationOnApprovalDeletion: pulumi.decodeOptionalInput(
        map['notificationOnApprovalDeletion'],
        (value) => value,
      ),
      serviceCatalogDeployment: pulumi.decodeOptionalInput(
        map['serviceCatalogDeployment'],
        (value) => value,
      ),
    );
  }
}
