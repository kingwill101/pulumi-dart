// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Request Metadata for approvals request.
class RequestMetadataResponse {
  /// Payload to be sent upon any action on approval request
  final pulumi.Input<String?>? approvalCallbackPayload;

  /// Route name for the approval callback
  final pulumi.Input<String?>? approvalCallbackRoute;

  /// Status of the approval. Uses ApprovalStatus enum.
  final pulumi.Input<String?>? approvalStatus;

  /// Resource Action of the item being approved or declined.
  final pulumi.Input<String> resourceAction;

  /// Creates a new [RequestMetadataResponse].
  /// [approvalCallbackPayload] Payload to be sent upon any action on approval request
  /// [approvalCallbackRoute] Route name for the approval callback
  /// [approvalStatus] Status of the approval. Uses ApprovalStatus enum.
  /// [resourceAction] Resource Action of the item being approved or declined.
  new({
    this.approvalCallbackPayload,
    this.approvalCallbackRoute,
    pulumi.Input<String?>? approvalStatus,
    required this.resourceAction,
  }) : approvalStatus = approvalStatus ?? pulumi.Input.fromValue('Pending');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalCallbackPayload': ?approvalCallbackPayload,
      'approvalCallbackRoute': ?approvalCallbackRoute,
      'approvalStatus': ?approvalStatus,
      'resourceAction': resourceAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalCallbackPayload: pulumi.decodeOptionalInput(
        map['approvalCallbackPayload'],
        pulumi.decodeString,
      ),
      approvalCallbackRoute: pulumi.decodeOptionalInput(
        map['approvalCallbackRoute'],
        pulumi.decodeString,
      ),
      approvalStatus: pulumi.decodeOptionalInput(
        map['approvalStatus'],
        pulumi.decodeString,
      ),
      resourceAction: pulumi.decodeInput(
        map['resourceAction'],
        pulumi.decodeString,
      ),
    );
  }
}
