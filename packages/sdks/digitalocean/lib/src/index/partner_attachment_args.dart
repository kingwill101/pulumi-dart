// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_attachment_bgp.dart';

/// {@template pulumi_index_partner_attachment_partner_attachment_args_doc}
/// The set of arguments for PartnerAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_partner_attachment_partner_attachment_args_doc}
class const PartnerAttachmentArgs({
  final pulumi.Input<PartnerAttachmentBgp?>? bgp,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The authentication key for the BGP session as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? bgpAuthKeyWo,

  /// The connection bandwidth in Mbps
  required final pulumi.Input<int> connectionBandwidthInMbps,

  /// The NaaS provider
  required final pulumi.Input<String> naasProvider,

  /// The name of the Partner Attachment
  final pulumi.Input<String?>? name,

  /// The UUID of the Parent Partner Attachment
  final pulumi.Input<String?>? parentUuid,

  /// The redundancy zone for the NaaS
  final pulumi.Input<String?>? redundancyZone,

  /// The region where the Partner Attachment will be created
  required final pulumi.Input<String> region,

  /// The list of VPC IDs to attach the Partner Attachment to
  required final pulumi.Input<List<String>> vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerAttachmentBgp,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'bgpAuthKeyWo': ?bgpAuthKeyWo,
      'connectionBandwidthInMbps': connectionBandwidthInMbps,
      'naasProvider': naasProvider,
      'name': ?name,
      'parentUuid': ?parentUuid,
      'redundancyZone': ?redundancyZone,
      'region': region,
      'vpcIds': vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeOptionalObjectInput(
        map['bgp'],
        PartnerAttachmentBgp.fromMap,
      ),
      bgpAuthKeyWo: pulumi.decodeOptionalInput(
        map['bgpAuthKeyWo'],
        pulumi.decodeString,
      ),
      connectionBandwidthInMbps: pulumi.decodeInput(
        map['connectionBandwidthInMbps'],
        pulumi.decodeInt,
      ),
      naasProvider: pulumi.decodeInput(
        map['naasProvider'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentUuid: pulumi.decodeOptionalInput(
        map['parentUuid'],
        pulumi.decodeString,
      ),
      redundancyZone: pulumi.decodeOptionalInput(
        map['redundancyZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vpcIds: pulumi.decodeInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
