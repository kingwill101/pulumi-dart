// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallFirewallStatusTransitGatewayAttachmentSyncState({
  /// Unique identifier of the transit gateway attachment.
  required final pulumi.Input<String> attachmentId,

  /// Message providing additional information about the current status.
  required final pulumi.Input<String> statusMessage,

  /// Current status of the transit gateway attachment.
  required final pulumi.Input<String> transitGatewayAttachmentStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'statusMessage': statusMessage,
      'transitGatewayAttachmentStatus': transitGatewayAttachmentStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      transitGatewayAttachmentStatus: pulumi.decodeInput(
        map['transitGatewayAttachmentStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
