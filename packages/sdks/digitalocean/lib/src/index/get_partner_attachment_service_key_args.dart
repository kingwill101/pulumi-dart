// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_partner_attachment_service_key_get_partner_attachment_service_key_args_doc}
/// Arguments for getPartnerAttachmentServiceKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_partner_attachment_service_key_get_partner_attachment_service_key_args_doc}
class const GetPartnerAttachmentServiceKeyArgs({
  required final pulumi.Input<String> attachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachmentId': attachmentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
