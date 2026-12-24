// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_keys_key_signing_key.dart';
import 'get_keys_zone_signing_key.dart';

/// Result data returned by getKeys.
class const GetKeysResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of Key-signing key (KSK) records. Structure is documented below. Additionally, the DS record is provided:
  final List<GetKeysKeySigningKey>? keySigningKeys,
  final String? managedZone,
  final String? project,

  /// A list of Zone-signing key (ZSK) records. Structure is documented below.
  final List<GetKeysZoneSigningKey>? zoneSigningKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keySigningKeys': ?switch (keySigningKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeysKeySigningKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'managedZone': ?managedZone,
      'project': ?project,
      'zoneSigningKeys': ?switch (zoneSigningKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeysZoneSigningKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keySigningKeys: pulumi.decodeOptional(
        map['keySigningKeys'],
        (value) => pulumi.decodeObjectList(value, GetKeysKeySigningKey.fromMap),
      ),
      managedZone: pulumi.decodeOptional(
        map['managedZone'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      zoneSigningKeys: pulumi.decodeOptional(
        map['zoneSigningKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeysZoneSigningKey.fromMap),
      ),
    );
  }
}
