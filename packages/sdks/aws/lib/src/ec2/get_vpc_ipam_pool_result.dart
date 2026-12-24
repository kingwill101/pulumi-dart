// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_pool_filter.dart';
import 'get_vpc_ipam_pool_source_resource.dart';

/// Result data returned by getVpcIpamPool.
class const GetVpcIpamPoolResult({
  /// IP protocol assigned to this pool.
  final String? addressFamily,

  /// Default netmask length for allocations added to this pool. If, for example, the CIDR assigned to this pool is `10.0.0.0/8` and you enter 16 here, new allocations will default to `10.0.0.0/16`.
  final int? allocationDefaultNetmaskLength,

  /// Maximum netmask length that will be required for CIDR allocations in this pool.
  final int? allocationMaxNetmaskLength,

  /// Minimum netmask length that will be required for CIDR allocations in this pool.
  final int? allocationMinNetmaskLength,

  /// Tags that are required to create resources in using this pool.
  final Map<String, String>? allocationResourceTags,

  /// ARN of the pool
  final String? arn,

  /// If enabled, IPAM will continuously look for resources within the CIDR range of this pool and automatically import them as allocations into your IPAM.
  final bool? autoImport,

  /// Limits which service in AWS that the pool can be used in. `ec2` for example, allows users to use space for Elastic IP addresses and VPCs.
  final String? awsService,

  /// Description for the IPAM pool.
  final String? description,
  final List<GetVpcIpamPoolFilter>? filters,

  /// ID of the IPAM pool.
  final String? id,
  final String? ipamPoolId,

  /// ID of the scope the pool belongs to.
  final String? ipamScopeId,

  /// Type of the scope the pool belongs to.
  final String? ipamScopeType,

  /// Locale is the Region where your pool is available for allocations. You can only create pools with locales that match the operating Regions of the IPAM. You can only create VPCs from a pool whose locale matches the VPC's Region.
  final String? locale,

  /// Depth of pools in your IPAM pool.
  final int? poolDepth,

  /// Whether IPv6 pool space is publicly advertisable over the internet.
  final bool? publiclyAdvertisable,
  final String? region,

  /// ID of the source IPAM pool.
  final String? sourceIpamPoolId,

  /// Resource used to create the resource planning pool.
  final List<GetVpcIpamPoolSourceResource>? sourceResources,

  /// State of the IPAM pool.
  final String? state,

  /// Map of tags to assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'allocationDefaultNetmaskLength': ?allocationDefaultNetmaskLength,
      'allocationMaxNetmaskLength': ?allocationMaxNetmaskLength,
      'allocationMinNetmaskLength': ?allocationMinNetmaskLength,
      'allocationResourceTags': ?allocationResourceTags,
      'arn': ?arn,
      'autoImport': ?autoImport,
      'awsService': ?awsService,
      'description': ?description,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcIpamPoolFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipamPoolId': ?ipamPoolId,
      'ipamScopeId': ?ipamScopeId,
      'ipamScopeType': ?ipamScopeType,
      'locale': ?locale,
      'poolDepth': ?poolDepth,
      'publiclyAdvertisable': ?publiclyAdvertisable,
      'region': ?region,
      'sourceIpamPoolId': ?sourceIpamPoolId,
      'sourceResources': ?switch (sourceResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpamPoolSourceResource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptional(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      allocationDefaultNetmaskLength: pulumi.decodeOptional(
        map['allocationDefaultNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMaxNetmaskLength: pulumi.decodeOptional(
        map['allocationMaxNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMinNetmaskLength: pulumi.decodeOptional(
        map['allocationMinNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationResourceTags: pulumi.decodeOptional(
        map['allocationResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoImport: pulumi.decodeOptional(map['autoImport'], pulumi.decodeBool),
      awsService: pulumi.decodeOptional(map['awsService'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcIpamPoolFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamPoolId: pulumi.decodeOptional(map['ipamPoolId'], pulumi.decodeString),
      ipamScopeId: pulumi.decodeOptional(
        map['ipamScopeId'],
        pulumi.decodeString,
      ),
      ipamScopeType: pulumi.decodeOptional(
        map['ipamScopeType'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptional(map['locale'], pulumi.decodeString),
      poolDepth: pulumi.decodeOptional(map['poolDepth'], pulumi.decodeInt),
      publiclyAdvertisable: pulumi.decodeOptional(
        map['publiclyAdvertisable'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sourceIpamPoolId: pulumi.decodeOptional(
        map['sourceIpamPoolId'],
        pulumi.decodeString,
      ),
      sourceResources: pulumi.decodeOptional(
        map['sourceResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcIpamPoolSourceResource.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
