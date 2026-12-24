// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_operating_region.dart';

/// Result data returned by getVpcIpam.
class const GetVpcIpamResult({
  /// ARN of the IPAM.
  final String? arn,

  /// Default resource discovery association ID.
  final String? defaultResourceDiscoveryAssociationId,

  /// Default resource discovery ID.
  final String? defaultResourceDiscoveryId,

  /// Description for the IPAM.
  final String? description,

  /// If private GUA is enabled.
  final bool? enablePrivateGua,
  final String? id,

  /// Region that the IPAM exists in.
  final String? ipamRegion,

  /// AWS account that is charged for active IP addresses managed in IPAM.
  final String? meteredAccount,

  /// Regions that the IPAM is configured to operate in.
  final List<GetVpcIpamOperatingRegion>? operatingRegions,

  /// ID of the account that owns this IPAM.
  final String? ownerId,

  /// ID of the default private scope.
  final String? privateDefaultScopeId,

  /// ID of the default public scope.
  final String? publicDefaultScopeId,
  final String? region,

  /// Number of resource discovery associations.
  final int? resourceDiscoveryAssociationCount,

  /// Number of scopes on this IPAM.
  final int? scopeCount,

  /// Current state of the IPAM.
  final String? state,

  /// State message of the IPAM.
  final String? stateMessage,

  /// Tags of the IPAM resource.
  final Map<String, String>? tags,

  /// IPAM Tier.
  final String? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultResourceDiscoveryAssociationId':
          ?defaultResourceDiscoveryAssociationId,
      'defaultResourceDiscoveryId': ?defaultResourceDiscoveryId,
      'description': ?description,
      'enablePrivateGua': ?enablePrivateGua,
      'id': ?id,
      'ipamRegion': ?ipamRegion,
      'meteredAccount': ?meteredAccount,
      'operatingRegions': ?switch (operatingRegions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpamOperatingRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ownerId': ?ownerId,
      'privateDefaultScopeId': ?privateDefaultScopeId,
      'publicDefaultScopeId': ?publicDefaultScopeId,
      'region': ?region,
      'resourceDiscoveryAssociationCount': ?resourceDiscoveryAssociationCount,
      'scopeCount': ?scopeCount,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'tags': ?tags,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      defaultResourceDiscoveryAssociationId: pulumi.decodeOptional(
        map['defaultResourceDiscoveryAssociationId'],
        pulumi.decodeString,
      ),
      defaultResourceDiscoveryId: pulumi.decodeOptional(
        map['defaultResourceDiscoveryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enablePrivateGua: pulumi.decodeOptional(
        map['enablePrivateGua'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamRegion: pulumi.decodeOptional(map['ipamRegion'], pulumi.decodeString),
      meteredAccount: pulumi.decodeOptional(
        map['meteredAccount'],
        pulumi.decodeString,
      ),
      operatingRegions: pulumi.decodeOptional(
        map['operatingRegions'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcIpamOperatingRegion.fromMap),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      privateDefaultScopeId: pulumi.decodeOptional(
        map['privateDefaultScopeId'],
        pulumi.decodeString,
      ),
      publicDefaultScopeId: pulumi.decodeOptional(
        map['publicDefaultScopeId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceDiscoveryAssociationCount: pulumi.decodeOptional(
        map['resourceDiscoveryAssociationCount'],
        pulumi.decodeInt,
      ),
      scopeCount: pulumi.decodeOptional(map['scopeCount'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
    );
  }
}
