// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_auth_id_characteristic.dart';

/// Result data returned by getApiShield.
class const GetApiShieldResult({
  final List<GetApiShieldAuthIdCharacteristic>? authIdCharacteristics,

  /// Identifier.
  final String? id,

  /// Ensures that the configuration is written or retrieved in normalized fashion
  final bool? normalize,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authIdCharacteristics': ?switch (authIdCharacteristics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiShieldAuthIdCharacteristic,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'normalize': ?normalize,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authIdCharacteristics: pulumi.decodeOptional(
        map['authIdCharacteristics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApiShieldAuthIdCharacteristic.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      normalize: pulumi.decodeOptional(map['normalize'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
