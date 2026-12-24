// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of static CIDR resource.
class const StaticCidrPropertiesResponse({
  /// List of IP address prefixes of the resource.
  final pulumi.Input<List<String>?>? addressPrefixes,
  final pulumi.Input<String?>? description,

  /// Number of IP addresses to allocate for a static CIDR resource. The IP addresses will be assigned based on IpamPools available space.
  final pulumi.Input<String?>? numberOfIPAddressesToAllocate,

  /// Provisioning states of a resource.
  required final pulumi.Input<String> provisioningState,

  /// Total number of IP addresses allocated for the static CIDR resource.
  required final pulumi.Input<String> totalNumberOfIPAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'description': ?description,
      'numberOfIPAddressesToAllocate': ?numberOfIPAddressesToAllocate,
      'provisioningState': provisioningState,
      'totalNumberOfIPAddresses': totalNumberOfIPAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      numberOfIPAddressesToAllocate: pulumi.decodeOptionalInput(
        map['numberOfIPAddressesToAllocate'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      totalNumberOfIPAddresses: pulumi.decodeInput(
        map['totalNumberOfIPAddresses'],
        pulumi.decodeString,
      ),
    );
  }
}
