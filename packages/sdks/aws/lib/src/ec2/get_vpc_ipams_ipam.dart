// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipams_ipam_operating_region.dart';

class const GetVpcIpamsIpam({
  /// ARN of the IPAM.
  required final pulumi.Input<String> arn,

  /// Default resource discovery association ID.
  required final pulumi.Input<String> defaultResourceDiscoveryAssociationId,

  /// Default resource discovery ID.
  required final pulumi.Input<String> defaultResourceDiscoveryId,

  /// Description for the IPAM.
  required final pulumi.Input<String> description,

  /// If private GUA is enabled.
  required final pulumi.Input<bool> enablePrivateGua,

  /// ID of the IPAM resource.
  required final pulumi.Input<String> id,

  /// Region that the IPAM exists in.
  required final pulumi.Input<String> ipamRegion,

  /// AWS account that is charged for active IP addresses managed in IPAM.
  required final pulumi.Input<String> meteredAccount,

  /// Regions that the IPAM is configured to operate in. See below.
  required final pulumi.Input<List<GetVpcIpamsIpamOperatingRegion>>
  operatingRegions,

  /// ID of the account that owns this IPAM.
  required final pulumi.Input<String> ownerId,

  /// ID of the default private scope.
  required final pulumi.Input<String> privateDefaultScopeId,

  /// ID of the default public scope.
  required final pulumi.Input<String> publicDefaultScopeId,

  /// Number of resource discovery associations.
  required final pulumi.Input<int> resourceDiscoveryAssociationCount,

  /// Number of scopes on this IPAM.
  required final pulumi.Input<int> scopeCount,

  /// Current state of the IPAM.
  required final pulumi.Input<String> state,

  /// State message of the IPAM.
  required final pulumi.Input<String> stateMessage,

  /// IPAM Tier.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'defaultResourceDiscoveryAssociationId':
          defaultResourceDiscoveryAssociationId,
      'defaultResourceDiscoveryId': defaultResourceDiscoveryId,
      'description': description,
      'enablePrivateGua': enablePrivateGua,
      'id': id,
      'ipamRegion': ipamRegion,
      'meteredAccount': meteredAccount,
      'operatingRegions':
          pulumi.Input.mapInputValue<
            List<GetVpcIpamsIpamOperatingRegion>,
            List<Map<String, dynamic>>
          >(
            operatingRegions,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcIpamsIpamOperatingRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ownerId,
      'privateDefaultScopeId': privateDefaultScopeId,
      'publicDefaultScopeId': publicDefaultScopeId,
      'resourceDiscoveryAssociationCount': resourceDiscoveryAssociationCount,
      'scopeCount': scopeCount,
      'state': state,
      'stateMessage': stateMessage,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      defaultResourceDiscoveryAssociationId: pulumi.decodeInput(
        map['defaultResourceDiscoveryAssociationId'],
        pulumi.decodeString,
      ),
      defaultResourceDiscoveryId: pulumi.decodeInput(
        map['defaultResourceDiscoveryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enablePrivateGua: pulumi.decodeInput(
        map['enablePrivateGua'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipamRegion: pulumi.decodeInput(map['ipamRegion'], pulumi.decodeString),
      meteredAccount: pulumi.decodeInput(
        map['meteredAccount'],
        pulumi.decodeString,
      ),
      operatingRegions: pulumi.decodeInput(
        map['operatingRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcIpamsIpamOperatingRegion.fromMap,
        ),
      ),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
      privateDefaultScopeId: pulumi.decodeInput(
        map['privateDefaultScopeId'],
        pulumi.decodeString,
      ),
      publicDefaultScopeId: pulumi.decodeInput(
        map['publicDefaultScopeId'],
        pulumi.decodeString,
      ),
      resourceDiscoveryAssociationCount: pulumi.decodeInput(
        map['resourceDiscoveryAssociationCount'],
        pulumi.decodeInt,
      ),
      scopeCount: pulumi.decodeInput(map['scopeCount'], pulumi.decodeInt),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
