// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_zones_managed_zone.dart';

/// Result data returned by getManagedZones.
class const GetManagedZonesResult({
  final String? id,

  /// A list of managed zones.
  final List<GetManagedZonesManagedZone>? managedZones,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedZones': ?switch (managedZones) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedZonesManagedZone,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedZones: pulumi.decodeOptional(
        map['managedZones'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagedZonesManagedZone.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
