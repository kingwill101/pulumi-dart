// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_partner_attachment_bgp.dart';

/// Result data returned by getPartnerAttachment.
class const GetPartnerAttachmentResult({
  final GetPartnerAttachmentBgp? bgp,
  final List<String>? childrens,
  final int? connectionBandwidthInMbps,
  final String? createdAt,
  final String? id,
  final String? naasProvider,
  final String? name,
  final String? parentUuid,
  final String? redundancyZone,
  final String? region,
  final String? state,
  final List<String>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp': ?bgp?.toMap(),
      'childrens': ?childrens,
      'connectionBandwidthInMbps': ?connectionBandwidthInMbps,
      'createdAt': ?createdAt,
      'id': ?id,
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
      bgp: pulumi.decodeNullableObject(
        map['bgp'],
        GetPartnerAttachmentBgp.fromMap,
      ),
      childrens: pulumi.decodeOptional(
        map['childrens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionBandwidthInMbps: pulumi.decodeOptional(
        map['connectionBandwidthInMbps'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      naasProvider: pulumi.decodeOptional(
        map['naasProvider'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentUuid: pulumi.decodeOptional(map['parentUuid'], pulumi.decodeString),
      redundancyZone: pulumi.decodeOptional(
        map['redundancyZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptional(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
