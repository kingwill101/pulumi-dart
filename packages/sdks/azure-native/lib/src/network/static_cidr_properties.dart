// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of static CIDR resource.
class const StaticCidrProperties({
  /// List of IP address prefixes of the resource.
  final pulumi.Input<List<String>?>? addressPrefixes,
  final pulumi.Input<String?>? description,

  /// Number of IP addresses to allocate for a static CIDR resource. The IP addresses will be assigned based on IpamPools available space.
  final pulumi.Input<String?>? numberOfIPAddressesToAllocate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'description': ?description,
      'numberOfIPAddressesToAllocate': ?numberOfIPAddressesToAllocate,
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
    );
  }
}
