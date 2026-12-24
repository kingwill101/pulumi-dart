// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_partner_attachment_bgp.dart';

/// {@template pulumi_index_get_partner_attachment_get_partner_attachment_args_doc}
/// Arguments for getPartnerAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_get_partner_attachment_get_partner_attachment_args_doc}
class const GetPartnerAttachmentArgs({
  final pulumi.Input<GetPartnerAttachmentBgp?>? bgp,
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? redundancyZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<
            GetPartnerAttachmentBgp,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'redundancyZone': ?redundancyZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeOptionalObjectInput(
        map['bgp'],
        GetPartnerAttachmentBgp.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redundancyZone: pulumi.decodeOptionalInput(
        map['redundancyZone'],
        pulumi.decodeString,
      ),
    );
  }
}
