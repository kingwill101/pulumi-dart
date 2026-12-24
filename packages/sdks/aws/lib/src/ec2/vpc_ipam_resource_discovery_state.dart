// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_resource_discovery_operating_region.dart';
import 'vpc_ipam_resource_discovery_organizational_unit_exclusion.dart';

/// Input properties used for looking up and filtering VpcIpamResourceDiscovery resources.
class const VpcIpamResourceDiscoveryState({
  /// ARN of IPAM Resource Discovery
  final pulumi.Input<String?>? arn,

  /// Description for the IPAM Resource Discovery.
  final pulumi.Input<String?>? description,

  /// Home region of the Resource Discovery
  final pulumi.Input<String?>? ipamResourceDiscoveryRegion,

  /// Boolean to identify if the Resource Discovery is the accounts default resource discovery
  final pulumi.Input<bool?>? isDefault,

  /// Regions the Resource Discovery will enable IPAM features for usage and monitoring. Locale is the Region where you want to make an IPAM pool available for allocations. You can only create pools with locales that match the operating Regions of the IPAM Resource Discovery. You can only create VPCs from a pool whose locale matches the VPC's Region. You specify a region using the regionName parameter. **You must set your provider block region as an operating_region.**
  final pulumi.Input<List<VpcIpamResourceDiscoveryOperatingRegion>?>?
  operatingRegions,

  /// Add an Organizational Unit (OU) exclusion to IPAM. If IPAM is integrated with AWS Organizations and OU exclusion is added, IPAM will not manage the IP addresses in accounts in the OU exclusion. Refer to [IPAM Quotas](https://docs.aws.amazon.com/vpc/latest/ipam/quotas-ipam.html) for the limit of exclusions that can be created.
  final pulumi.Input<
    List<VpcIpamResourceDiscoveryOrganizationalUnitExclusion>?
  >?
  organizationalUnitExclusions,

  /// Account ID for the account that manages the Resource Discovery
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'ipamResourceDiscoveryRegion': ?ipamResourceDiscoveryRegion,
      'isDefault': ?isDefault,
      'operatingRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcIpamResourceDiscoveryOperatingRegion>,
            List<Map<String, dynamic>>
          >(
            operatingRegions,
            (value) =>
                pulumi.Input.encodeList<
                  VpcIpamResourceDiscoveryOperatingRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'organizationalUnitExclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcIpamResourceDiscoveryOrganizationalUnitExclusion>,
            List<Map<String, dynamic>>
          >(
            organizationalUnitExclusions,
            (value) =>
                pulumi.Input.encodeList<
                  VpcIpamResourceDiscoveryOrganizationalUnitExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipamResourceDiscoveryRegion: pulumi.decodeOptionalInput(
        map['ipamResourceDiscoveryRegion'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      operatingRegions: pulumi.decodeOptionalInput(
        map['operatingRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcIpamResourceDiscoveryOperatingRegion.fromMap,
        ),
      ),
      organizationalUnitExclusions: pulumi.decodeOptionalInput(
        map['organizationalUnitExclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcIpamResourceDiscoveryOrganizationalUnitExclusion.fromMap,
        ),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
