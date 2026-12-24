// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_operating_region.dart';

/// Input properties used for looking up and filtering VpcIpam resources.
class const VpcIpamState({
  /// ARN of IPAM
  final pulumi.Input<String?>? arn,

  /// Whether to quickly delete an IPAM, private scopes, pools in private scopes, and any allocations in the pools in private scopes.
  final pulumi.Input<bool?>? cascade,

  /// IPAM's default resource discovery association ID.
  final pulumi.Input<String?>? defaultResourceDiscoveryAssociationId,

  /// IPAM's default resource discovery ID.
  final pulumi.Input<String?>? defaultResourceDiscoveryId,

  /// Description for the IPAM.
  final pulumi.Input<String?>? description,

  /// Whether to use your own GUA ranges as private IPv6 addresses. Default: `false`.
  final pulumi.Input<bool?>? enablePrivateGua,

  /// AWS account that is charged for active IP addresses managed in IPAM. Valid values are `ipam-owner` (default) and `resource-owner`.
  final pulumi.Input<String?>? meteredAccount,

  /// Locales that can be chosen when you create pools. Locale is the Region where you want to make an IPAM pool available for allocations. You can only create pools with locales that match the operating Regions of the IPAM. You can only create VPCs from a pool whose locale matches the VPC's Region. You specify a region using the regionName parameter. You **must** set your provider block region as an operating_region.
  final pulumi.Input<List<VpcIpamOperatingRegion>?>? operatingRegions,

  /// ID of the IPAM's private scope. A scope is a top-level container in IPAM. Each scope represents an IP-independent network. Scopes enable you to represent networks where you have overlapping IP space. When you create an IPAM, IPAM automatically creates two scopes: public and private. The private scope is intended for private IP space. The public scope is intended for all internet-routable IP space.
  final pulumi.Input<String?>? privateDefaultScopeId,

  /// ID of the IPAM's public scope. A scope is a top-level container in IPAM. Each scope represents an IP-independent network. Scopes enable you to represent networks where you have overlapping IP space. When you create an IPAM, IPAM automatically creates two scopes: public and private. The private scope is intended for private IP space. The public scope is intended for all internet-routable IP space.
  final pulumi.Input<String?>? publicDefaultScopeId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of scopes in the IPAM.
  final pulumi.Input<int?>? scopeCount,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// specifies the IPAM tier. Valid options include `free` and `advanced`. Default is `advanced`.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cascade': ?cascade,
      'defaultResourceDiscoveryAssociationId':
          ?defaultResourceDiscoveryAssociationId,
      'defaultResourceDiscoveryId': ?defaultResourceDiscoveryId,
      'description': ?description,
      'enablePrivateGua': ?enablePrivateGua,
      'meteredAccount': ?meteredAccount,
      'operatingRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcIpamOperatingRegion>,
            List<Map<String, dynamic>>
          >(
            operatingRegions,
            (value) =>
                pulumi.Input.encodeList<
                  VpcIpamOperatingRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateDefaultScopeId': ?privateDefaultScopeId,
      'publicDefaultScopeId': ?publicDefaultScopeId,
      'region': ?region,
      'scopeCount': ?scopeCount,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cascade: pulumi.decodeOptionalInput(map['cascade'], pulumi.decodeBool),
      defaultResourceDiscoveryAssociationId: pulumi.decodeOptionalInput(
        map['defaultResourceDiscoveryAssociationId'],
        pulumi.decodeString,
      ),
      defaultResourceDiscoveryId: pulumi.decodeOptionalInput(
        map['defaultResourceDiscoveryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enablePrivateGua: pulumi.decodeOptionalInput(
        map['enablePrivateGua'],
        pulumi.decodeBool,
      ),
      meteredAccount: pulumi.decodeOptionalInput(
        map['meteredAccount'],
        pulumi.decodeString,
      ),
      operatingRegions: pulumi.decodeOptionalInput(
        map['operatingRegions'],
        (value) =>
            pulumi.decodeObjectList(value, VpcIpamOperatingRegion.fromMap),
      ),
      privateDefaultScopeId: pulumi.decodeOptionalInput(
        map['privateDefaultScopeId'],
        pulumi.decodeString,
      ),
      publicDefaultScopeId: pulumi.decodeOptionalInput(
        map['publicDefaultScopeId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scopeCount: pulumi.decodeOptionalInput(
        map['scopeCount'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
