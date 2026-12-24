// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IpamPool association information.
class const PoolAssociationResponse({
  /// List of assigned IP address prefixes in the IpamPool of the associated resource.
  required final pulumi.Input<List<String>> addressPrefixes,

  /// Creation time of the association.
  required final pulumi.Input<String> createdAt,
  final pulumi.Input<String?>? description,

  /// Total number of reserved IP addresses of the association.
  required final pulumi.Input<String> numberOfReservedIPAddresses,

  /// IpamPool id for which the resource is associated to.
  final pulumi.Input<String?>? poolId,

  /// Expire time for IP addresses reserved.
  required final pulumi.Input<String> reservationExpiresAt,

  /// List of reserved IP address prefixes in the IpamPool of the associated resource.
  required final pulumi.Input<List<String>> reservedPrefixes,

  /// Resource id of the associated Azure resource.
  required final pulumi.Input<String> resourceId,

  /// Total number of assigned IP addresses of the association.
  required final pulumi.Input<String> totalNumberOfIPAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'createdAt': createdAt,
      'description': ?description,
      'numberOfReservedIPAddresses': numberOfReservedIPAddresses,
      'poolId': ?poolId,
      'reservationExpiresAt': reservationExpiresAt,
      'reservedPrefixes': reservedPrefixes,
      'resourceId': resourceId,
      'totalNumberOfIPAddresses': totalNumberOfIPAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      numberOfReservedIPAddresses: pulumi.decodeInput(
        map['numberOfReservedIPAddresses'],
        pulumi.decodeString,
      ),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
      reservationExpiresAt: pulumi.decodeInput(
        map['reservationExpiresAt'],
        pulumi.decodeString,
      ),
      reservedPrefixes: pulumi.decodeInput(
        map['reservedPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      totalNumberOfIPAddresses: pulumi.decodeInput(
        map['totalNumberOfIPAddresses'],
        pulumi.decodeString,
      ),
    );
  }
}
