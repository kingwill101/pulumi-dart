// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_basics_response.dart';

/// Result data returned by getIpamPoolUsage.
class const GetIpamPoolUsageResult({
  /// List of IP address prefixes of the resource.
  final List<String>? addressPrefixes,

  /// List of assigned IP address prefixes.
  final List<String>? allocatedAddressPrefixes,

  /// List of available IP address prefixes.
  final List<String>? availableAddressPrefixes,

  /// List of IpamPool that are children of this IpamPool.
  final List<ResourceBasicsResponse>? childPools,

  /// Total number of assigned IP addresses in the IpamPool.
  final String? numberOfAllocatedIPAddresses,

  /// Total number of available IP addresses in the IpamPool.
  final String? numberOfAvailableIPAddresses,

  /// Total number of reserved IP addresses in the IpamPool.
  final String? numberOfReservedIPAddresses,

  /// List of reserved IP address prefixes. These IP addresses could be reclaimed if not assigned in the given time.
  final List<String>? reservedAddressPrefixes,

  /// Total number of IP addresses managed in the IpamPool.
  final String? totalNumberOfIPAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'allocatedAddressPrefixes': ?allocatedAddressPrefixes,
      'availableAddressPrefixes': ?availableAddressPrefixes,
      'childPools': ?switch (childPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceBasicsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'numberOfAllocatedIPAddresses': ?numberOfAllocatedIPAddresses,
      'numberOfAvailableIPAddresses': ?numberOfAvailableIPAddresses,
      'numberOfReservedIPAddresses': ?numberOfReservedIPAddresses,
      'reservedAddressPrefixes': ?reservedAddressPrefixes,
      'totalNumberOfIPAddresses': ?totalNumberOfIPAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allocatedAddressPrefixes: pulumi.decodeOptional(
        map['allocatedAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableAddressPrefixes: pulumi.decodeOptional(
        map['availableAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      childPools: pulumi.decodeOptional(
        map['childPools'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceBasicsResponse.fromMap),
      ),
      numberOfAllocatedIPAddresses: pulumi.decodeOptional(
        map['numberOfAllocatedIPAddresses'],
        pulumi.decodeString,
      ),
      numberOfAvailableIPAddresses: pulumi.decodeOptional(
        map['numberOfAvailableIPAddresses'],
        pulumi.decodeString,
      ),
      numberOfReservedIPAddresses: pulumi.decodeOptional(
        map['numberOfReservedIPAddresses'],
        pulumi.decodeString,
      ),
      reservedAddressPrefixes: pulumi.decodeOptional(
        map['reservedAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalNumberOfIPAddresses: pulumi.decodeOptional(
        map['totalNumberOfIPAddresses'],
        pulumi.decodeString,
      ),
    );
  }
}
