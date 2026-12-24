// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_attachment_bgp.dart';

/// Input properties used for looking up and filtering PartnerAttachment resources.
class const PartnerAttachmentState({
  final pulumi.Input<PartnerAttachmentBgp?>? bgp,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The authentication key for the BGP session as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? bgpAuthKeyWo,

  /// The children uuids of Partner Attachment
  final pulumi.Input<List<String>?>? childrens,

  /// The connection bandwidth in Mbps
  final pulumi.Input<int?>? connectionBandwidthInMbps,

  /// The date and time when the Partner Attachment was created
  final pulumi.Input<String?>? createdAt,

  /// The NaaS provider
  final pulumi.Input<String?>? naasProvider,

  /// The name of the Partner Attachment
  final pulumi.Input<String?>? name,

  /// The UUID of the Parent Partner Attachment
  final pulumi.Input<String?>? parentUuid,

  /// The redundancy zone for the NaaS
  final pulumi.Input<String?>? redundancyZone,

  /// The region where the Partner Attachment will be created
  final pulumi.Input<String?>? region,

  /// The state of the Partner Attachment
  final pulumi.Input<String?>? state,

  /// The list of VPC IDs to attach the Partner Attachment to
  final pulumi.Input<List<String>?>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerAttachmentBgp,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'bgpAuthKeyWo': ?bgpAuthKeyWo,
      'childrens': ?childrens,
      'connectionBandwidthInMbps': ?connectionBandwidthInMbps,
      'createdAt': ?createdAt,
      'naasProvider': ?naasProvider,
      'name': ?name,
      'parentUuid': ?parentUuid,
      'redundancyZone': ?redundancyZone,
      'region': ?region,
      'state': ?state,
      'vpcIds': ?vpcIds,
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
      childrens: pulumi.decodeOptionalInput(
        map['childrens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionBandwidthInMbps: pulumi.decodeOptionalInput(
        map['connectionBandwidthInMbps'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      naasProvider: pulumi.decodeOptionalInput(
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptionalInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
