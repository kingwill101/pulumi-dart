// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcIpamPoolsIpamPool({
  /// IP protocol assigned to this pool.
  required final pulumi.Input<String> addressFamily,

  /// Default netmask length for allocations added to this pool. If, for example, the CIDR assigned to this pool is `10.0.0.0/8` and you enter 16 here, new allocations will default to `10.0.0.0/16`.
  required final pulumi.Input<int> allocationDefaultNetmaskLength,

  /// Maximum netmask length that will be required for CIDR allocations in this pool.
  required final pulumi.Input<int> allocationMaxNetmaskLength,

  /// Minimum netmask length that will be required for CIDR allocations in this pool.
  required final pulumi.Input<int> allocationMinNetmaskLength,

  /// Tags that are required to create resources in using this pool.
  required final pulumi.Input<Map<String, String>> allocationResourceTags,

  /// ARN of the pool
  required final pulumi.Input<String> arn,

  /// If enabled, IPAM will continuously look for resources within the CIDR range of this pool and automatically import them as allocations into your IPAM.
  required final pulumi.Input<bool> autoImport,

  /// Limits which service in AWS that the pool can be used in. `ec2` for example, allows users to use space for Elastic IP addresses and VPCs.
  required final pulumi.Input<String> awsService,

  /// Description for the IPAM pool.
  required final pulumi.Input<String> description,

  /// ID of the IPAM pool.
  required final pulumi.Input<String> id,

  /// ID of the scope the pool belongs to.
  required final pulumi.Input<String> ipamScopeId,

  /// Type of the scope the pool belongs to.
  required final pulumi.Input<String> ipamScopeType,

  /// Locale is the Region where your pool is available for allocations. You can only create pools with locales that match the operating Regions of the IPAM. You can only create VPCs from a pool whose locale matches the VPC's Region.
  required final pulumi.Input<String> locale,

  /// Depth of pools in your IPAM pool.
  required final pulumi.Input<int> poolDepth,

  /// Whether IPv6 pool space is publicly advertisable over the internet.
  required final pulumi.Input<bool> publiclyAdvertisable,

  /// ID of the source IPAM pool.
  required final pulumi.Input<String> sourceIpamPoolId,

  /// State of the IPAM pool.
  required final pulumi.Input<String> state,

  /// Map of tags to assigned to the resource.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': addressFamily,
      'allocationDefaultNetmaskLength': allocationDefaultNetmaskLength,
      'allocationMaxNetmaskLength': allocationMaxNetmaskLength,
      'allocationMinNetmaskLength': allocationMinNetmaskLength,
      'allocationResourceTags': allocationResourceTags,
      'arn': arn,
      'autoImport': autoImport,
      'awsService': awsService,
      'description': description,
      'id': id,
      'ipamScopeId': ipamScopeId,
      'ipamScopeType': ipamScopeType,
      'locale': locale,
      'poolDepth': poolDepth,
      'publiclyAdvertisable': publiclyAdvertisable,
      'sourceIpamPoolId': sourceIpamPoolId,
      'state': state,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      allocationDefaultNetmaskLength: pulumi.decodeInput(
        map['allocationDefaultNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMaxNetmaskLength: pulumi.decodeInput(
        map['allocationMaxNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationMinNetmaskLength: pulumi.decodeInput(
        map['allocationMinNetmaskLength'],
        pulumi.decodeInt,
      ),
      allocationResourceTags: pulumi.decodeInput(
        map['allocationResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      autoImport: pulumi.decodeInput(map['autoImport'], pulumi.decodeBool),
      awsService: pulumi.decodeInput(map['awsService'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipamScopeId: pulumi.decodeInput(map['ipamScopeId'], pulumi.decodeString),
      ipamScopeType: pulumi.decodeInput(
        map['ipamScopeType'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeInput(map['locale'], pulumi.decodeString),
      poolDepth: pulumi.decodeInput(map['poolDepth'], pulumi.decodeInt),
      publiclyAdvertisable: pulumi.decodeInput(
        map['publiclyAdvertisable'],
        pulumi.decodeBool,
      ),
      sourceIpamPoolId: pulumi.decodeInput(
        map['sourceIpamPoolId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
