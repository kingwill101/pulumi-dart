// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Result data returned by getIpAllocation.
class GetIpAllocationResult {
  /// IpAllocation tags.
  final Map<String, String>? allocationTags;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// Resource ID.
  final String? id;

  /// The IPAM allocation ID.
  final String? ipamAllocationId;

  /// Resource location.
  final String? location;

  /// Resource name.
  final String? name;

  /// The address prefix for the IpAllocation.
  final String? prefix;

  /// The address prefix length for the IpAllocation.
  final int? prefixLength;

  /// The address prefix Type for the IpAllocation.
  final String? prefixType;

  /// The Subnet that using the prefix of this IpAllocation resource.
  final SubResourceResponse? subnet;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Resource type.
  final String? type;

  /// The VirtualNetwork that using the prefix of this IpAllocation resource.
  final SubResourceResponse? virtualNetwork;

  /// Creates a new [GetIpAllocationResult].
  /// [allocationTags] IpAllocation tags.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Resource ID.
  /// [ipamAllocationId] The IPAM allocation ID.
  /// [location] Resource location.
  /// [name] Resource name.
  /// [prefix] The address prefix for the IpAllocation.
  /// [prefixLength] The address prefix length for the IpAllocation.
  /// [prefixType] The address prefix Type for the IpAllocation.
  /// [subnet] The Subnet that using the prefix of this IpAllocation resource.
  /// [tags] Resource tags.
  /// [type] Resource type.
  /// [virtualNetwork] The VirtualNetwork that using the prefix of this IpAllocation resource.
  new({
    this.allocationTags,
    this.azureApiVersion,
    this.etag,
    this.id,
    this.ipamAllocationId,
    this.location,
    this.name,
    this.prefix,
    int? prefixLength,
    this.prefixType,
    this.subnet,
    this.tags,
    this.type,
    this.virtualNetwork,
  }) : prefixLength = prefixLength ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationTags': ?allocationTags,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'ipamAllocationId': ?ipamAllocationId,
      'location': ?location,
      'name': ?name,
      'prefix': ?prefix,
      'prefixLength': ?prefixLength,
      'prefixType': ?prefixType,
      'subnet': ?subnet?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetwork': ?virtualNetwork?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationTags: pulumi.decodeOptional(
        map['allocationTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamAllocationId: pulumi.decodeOptional(
        map['ipamAllocationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      prefixLength: pulumi.decodeOptional(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      prefixType: pulumi.decodeOptional(map['prefixType'], pulumi.decodeString),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubResourceResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
