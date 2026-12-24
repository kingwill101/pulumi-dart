// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_ip_allocation_args_doc}
/// The set of arguments for IpAllocation.
/// {@endtemplate}
/// {@macro pulumi_network_ip_allocation_args_doc}
class IpAllocationArgs {
  /// IpAllocation tags.
  final pulumi.Input<Map<String, String>?>? allocationTags;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// The name of the IpAllocation.
  final pulumi.Input<String?>? ipAllocationName;

  /// The IPAM allocation ID.
  final pulumi.Input<String?>? ipamAllocationId;

  /// Resource location.
  final pulumi.Input<String?>? location;

  /// The address prefix for the IpAllocation.
  final pulumi.Input<String?>? prefix;

  /// The address prefix length for the IpAllocation.
  final pulumi.Input<int?>? prefixLength;

  /// The address prefix Type for the IpAllocation.
  final pulumi.Input<dynamic>? prefixType;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The type for the IpAllocation.
  final pulumi.Input<dynamic>? type;

  /// Creates a new [IpAllocationArgs].
  /// [allocationTags] IpAllocation tags.
  /// [id] Resource ID.
  /// [ipAllocationName] The name of the IpAllocation.
  /// [ipamAllocationId] The IPAM allocation ID.
  /// [location] Resource location.
  /// [prefix] The address prefix for the IpAllocation.
  /// [prefixLength] The address prefix length for the IpAllocation.
  /// [prefixType] The address prefix Type for the IpAllocation.
  /// [resourceGroupName] The name of the resource group.
  /// [tags] Resource tags.
  /// [type] The type for the IpAllocation.
  new({
    this.allocationTags,
    this.id,
    this.ipAllocationName,
    this.ipamAllocationId,
    this.location,
    this.prefix,
    pulumi.Input<int?>? prefixLength,
    this.prefixType,
    required this.resourceGroupName,
    this.tags,
    this.type,
  }) : prefixLength = prefixLength ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationTags': ?allocationTags,
      'id': ?id,
      'ipAllocationName': ?ipAllocationName,
      'ipamAllocationId': ?ipamAllocationId,
      'location': ?location,
      'prefix': ?prefix,
      'prefixLength': ?prefixLength,
      'prefixType': ?prefixType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationTags: pulumi.decodeOptionalInput(
        map['allocationTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAllocationName: pulumi.decodeOptionalInput(
        map['ipAllocationName'],
        pulumi.decodeString,
      ),
      ipamAllocationId: pulumi.decodeOptionalInput(
        map['ipamAllocationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      prefixLength: pulumi.decodeOptionalInput(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      prefixType: pulumi.decodeOptionalInput(
        map['prefixType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
