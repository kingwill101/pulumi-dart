// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_multicast_domain_association.dart';
import 'get_multicast_domain_filter.dart';
import 'get_multicast_domain_member.dart';
import 'get_multicast_domain_source.dart';

/// Result data returned by getMulticastDomain.
class const GetMulticastDomainResult({
  /// EC2 Transit Gateway Multicast Domain ARN.
  final String? arn,

  /// EC2 Transit Gateway Multicast Domain Associations
  final List<GetMulticastDomainAssociation>? associations,

  /// Whether to automatically accept cross-account subnet associations that are associated with the EC2 Transit Gateway Multicast Domain.
  final String? autoAcceptSharedAssociations,
  final List<GetMulticastDomainFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether to enable Internet Group Management Protocol (IGMP) version 2 for the EC2 Transit Gateway Multicast Domain.
  final String? igmpv2Support,

  /// EC2 Multicast Domain Group Members
  final List<GetMulticastDomainMember>? members,

  /// Identifier of the AWS account that owns the EC2 Transit Gateway Multicast Domain.
  final String? ownerId,
  final String? region,

  /// EC2 Multicast Domain Group Sources
  final List<GetMulticastDomainSource>? sources,
  final String? state,

  /// Whether to enable support for statically configuring multicast group sources for the EC2 Transit Gateway Multicast Domain.
  final String? staticSourcesSupport,

  /// Key-value tags for the EC2 Transit Gateway Multicast Domain.
  final Map<String, String>? tags,

  /// The ID of the transit gateway attachment.
  final String? transitGatewayAttachmentId,

  /// EC2 Transit Gateway identifier.
  final String? transitGatewayId,
  final String? transitGatewayMulticastDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMulticastDomainAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoAcceptSharedAssociations': ?autoAcceptSharedAssociations,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMulticastDomainFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'igmpv2Support': ?igmpv2Support,
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMulticastDomainMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ownerId': ?ownerId,
      'region': ?region,
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMulticastDomainSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'staticSourcesSupport': ?staticSourcesSupport,
      'tags': ?tags,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
      'transitGatewayMulticastDomainId': ?transitGatewayMulticastDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMulticastDomainAssociation.fromMap,
        ),
      ),
      autoAcceptSharedAssociations: pulumi.decodeOptional(
        map['autoAcceptSharedAssociations'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetMulticastDomainFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      igmpv2Support: pulumi.decodeOptional(
        map['igmpv2Support'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptional(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, GetMulticastDomainMember.fromMap),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, GetMulticastDomainSource.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      staticSourcesSupport: pulumi.decodeOptional(
        map['staticSourcesSupport'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeOptional(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayMulticastDomainId: pulumi.decodeOptional(
        map['transitGatewayMulticastDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
