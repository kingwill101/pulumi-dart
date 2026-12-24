// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallFirewallStatusTransitGatewayAttachmentSyncState({
  /// Unique identifier of the transit gateway attachment.
  final pulumi.Input<String?>? attachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachmentId': ?attachmentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
