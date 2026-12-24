// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_pool_source_resource.dart';

/// Input properties used for looking up and filtering VpcIpamPool resources.
class const VpcIpamPoolState({
  /// IP protocol assigned to this pool. You must choose either IPv4 or IPv6 protocol for a pool.
  final pulumi.Input<String?>? addressFamily,

  /// Default netmask length for allocations added to this pool. If, for example, the CIDR assigned to this pool is 10.0.0.0/8 and you enter 16 here, new allocations will default to 10.0.0.0/16 (unless you provide a different netmask value when you create the new allocation).
  final pulumi.Input<int?>? allocationDefaultNetmaskLength,

  /// Maximum netmask length that will be required for CIDR allocations in this pool.
  final pulumi.Input<int?>? allocationMaxNetmaskLength,

  /// Minimum netmask length that will be required for CIDR allocations in this pool.
  final pulumi.Input<int?>? allocationMinNetmaskLength,

  /// Tags that are required for resources that use CIDRs from this IPAM pool. Resources that do not have these tags will not be allowed to allocate space from the pool. If the resources have their tags changed after they have allocated space or if the allocation tagging requirements are changed on the pool, the resource may be marked as noncompliant.
  final pulumi.Input<Map<String, String>?>? allocationResourceTags,

  /// ARN of IPAM
  final pulumi.Input<String?>? arn,

  /// Whether to automatically import any VPCs you have in your scope that fall within the CIDR range in the pool.
  final pulumi.Input<bool?>? autoImport,

  /// Limits which AWS service the pool can be used in. Only useable on public scopes. Valid Values: `ec2`.
  final pulumi.Input<String?>? awsService,

  /// Whether to quickly delete an IPAM pool and all resources within that pool, including provisioned CIDRs, allocations, and other pools.
  final pulumi.Input<bool?>? cascade,

  /// Description for the IPAM pool.
  final pulumi.Input<String?>? description,

  /// ID of the scope in which you would like to create the IPAM pool.
  final pulumi.Input<String?>? ipamScopeId,

  /// Type of the scope the pool belongs to.
  final pulumi.Input<String?>? ipamScopeType,

  /// Locale in which you would like to create the IPAM pool. Locale is the Region where you want to make an IPAM pool available for allocations. You can only create pools with locales that match the operating Regions of the IPAM. You can only create VPCs from a pool whose locale matches the VPC's Region. Possible values: Any AWS region, such as `us-east-1`.
  final pulumi.Input<String?>? locale,

  /// Depth of pools in your IPAM pool.
  final pulumi.Input<int?>? poolDepth,

  /// IP address source for pools in the public scope. Only used for provisioning IP address CIDRs to pools in the public scope. Valid values are `byoip` or `amazon`. Default is `byoip`.
  final pulumi.Input<String?>? publicIpSource,

  /// Whether IPv6 pool space is publicly advertisable over the internet. This argument is required if `addressFamily = "ipv6"` and `publicIpSource = "byoip"`, default is `false`. This option is not available for IPv4 pool space or if `publicIpSource = "amazon"`. Setting this argument to `true` when it is not available may result in erroneous differences being reported.
  final pulumi.Input<bool?>? publiclyAdvertisable,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the source IPAM pool. Use this argument to create a child pool within an existing pool.
  final pulumi.Input<String?>? sourceIpamPoolId,

  /// Resource to use to use to configure a resource planning IPAM Pool. If configured, the `locale` of the parent pool must match the region that the VPC resides in.
  final pulumi.Input<VpcIpamPoolSourceResource?>? sourceResource,

  /// State of the IPAM pool.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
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
      'cascade': ?cascade,
      'description': ?description,
      'ipamScopeId': ?ipamScopeId,
      'ipamScopeType': ?ipamScopeType,
      'locale': ?locale,
      'poolDepth': ?poolDepth,
      'publicIpSource': ?publicIpSource,
      'publiclyAdvertisable': ?publiclyAdvertisable,
      'region': ?region,
      'sourceIpamPoolId': ?sourceIpamPoolId,
      'sourceResource':
          ?pulumi.Input.mapOptionalInputValue<
            VpcIpamPoolSourceResource,
            Map<String, dynamic>
          >(sourceResource, (value) => value.toMap()),
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptionalInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      allocationDefaultNetmaskLength: pulumi.decodeOptionalInput(
        map['allocationDefaultNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMaxNetmaskLength: pulumi.decodeOptionalInput(
        map['allocationMaxNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMinNetmaskLength: pulumi.decodeOptionalInput(
        map['allocationMinNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationResourceTags: pulumi.decodeOptionalInput(
        map['allocationResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoImport: pulumi.decodeOptionalInput(
        map['autoImport'],
        pulumi.decodeBool,
      ),
      awsService: pulumi.decodeOptionalInput(
        map['awsService'],
        pulumi.decodeString,
      ),
      cascade: pulumi.decodeOptionalInput(map['cascade'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipamScopeId: pulumi.decodeOptionalInput(
        map['ipamScopeId'],
        pulumi.decodeString,
      ),
      ipamScopeType: pulumi.decodeOptionalInput(
        map['ipamScopeType'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      poolDepth: pulumi.decodeOptionalInput(map['poolDepth'], pulumi.decodeInt),
      publicIpSource: pulumi.decodeOptionalInput(
        map['publicIpSource'],
        pulumi.decodeString,
      ),
      publiclyAdvertisable: pulumi.decodeOptionalInput(
        map['publiclyAdvertisable'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceIpamPoolId: pulumi.decodeOptionalInput(
        map['sourceIpamPoolId'],
        pulumi.decodeString,
      ),
      sourceResource: pulumi.decodeOptionalObjectInput(
        map['sourceResource'],
        VpcIpamPoolSourceResource.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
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
