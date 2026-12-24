// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_named_location_country.dart';
import 'get_named_location_ip.dart';

/// Result data returned by getNamedLocation.
class const GetNamedLocationResult({
  final List<GetNamedLocationCountry>? countries,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetNamedLocationIp>? ips,
  final String? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countries': ?switch (countries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNamedLocationCountry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'displayName': ?displayName,
      'id': ?id,
      'ips': ?switch (ips) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNamedLocationIp, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countries: pulumi.decodeOptional(
        map['countries'],
        (value) =>
            pulumi.decodeObjectList(value, GetNamedLocationCountry.fromMap),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ips: pulumi.decodeOptional(
        map['ips'],
        (value) => pulumi.decodeObjectList(value, GetNamedLocationIp.fromMap),
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
    );
  }
}
