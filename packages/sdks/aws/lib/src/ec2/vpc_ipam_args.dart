// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_operating_region.dart';

/// {@template pulumi_ec2_vpc_ipam_vpc_ipam_args_doc}
/// The set of arguments for VpcIpam.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_ipam_vpc_ipam_args_doc}
class const VpcIpamArgs({
  /// Whether to quickly delete an IPAM, private scopes, pools in private scopes, and any allocations in the pools in private scopes.
  final pulumi.Input<bool?>? cascade,

  /// Description for the IPAM.
  final pulumi.Input<String?>? description,

  /// Whether to use your own GUA ranges as private IPv6 addresses. Default: `false`.
  final pulumi.Input<bool?>? enablePrivateGua,

  /// AWS account that is charged for active IP addresses managed in IPAM. Valid values are `ipam-owner` (default) and `resource-owner`.
  final pulumi.Input<String?>? meteredAccount,

  /// Locales that can be chosen when you create pools. Locale is the Region where you want to make an IPAM pool available for allocations. You can only create pools with locales that match the operating Regions of the IPAM. You can only create VPCs from a pool whose locale matches the VPC's Region. You specify a region using the regionName parameter. You **must** set your provider block region as an operating_region.
  required final pulumi.Input<List<VpcIpamOperatingRegion>> operatingRegions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// specifies the IPAM tier. Valid options include `free` and `advanced`. Default is `advanced`.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cascade': ?cascade,
      'description': ?description,
      'enablePrivateGua': ?enablePrivateGua,
      'meteredAccount': ?meteredAccount,
      'operatingRegions':
          pulumi.Input.mapInputValue<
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
      'region': ?region,
      'tags': ?tags,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cascade: pulumi.decodeOptionalInput(map['cascade'], pulumi.decodeBool),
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
      operatingRegions: pulumi.decodeInput(
        map['operatingRegions'],
        (value) =>
            pulumi.decodeObjectList(value, VpcIpamOperatingRegion.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
