// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_addresses_address.dart';

/// Result data returned by getAddresses.
class const GetAddressesResult({
  /// A list of addresses matching the filter. Structure is defined below.
  final List<GetAddressesAddress>? addresses,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,

  /// The region in which the address resides.
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?switch (addresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAddressesAddress, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filter': ?filter,
      'id': ?id,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeObjectList(value, GetAddressesAddress.fromMap),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
