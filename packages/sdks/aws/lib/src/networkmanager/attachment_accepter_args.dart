// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_attachment_accepter_attachment_accepter_args_doc}
/// The set of arguments for AttachmentAccepter.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_attachment_accepter_attachment_accepter_args_doc}
class const AttachmentAccepterArgs({
  /// ID of the attachment.
  required final pulumi.Input<String> attachmentId,

  /// Type of attachment. Valid values: `CONNECT`, `DIRECT_CONNECT_GATEWAY`, `SITE_TO_SITE_VPN`, `TRANSIT_GATEWAY_ROUTE_TABLE`, `VPC`.
  required final pulumi.Input<String> attachmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'attachmentType': attachmentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      attachmentType: pulumi.decodeInput(
        map['attachmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
