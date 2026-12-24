// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_auth_id_characteristic.dart';

/// Input properties used for looking up and filtering ApiShield resources.
class const ApiShieldState({
  final pulumi.Input<List<ApiShieldAuthIdCharacteristic>?>?
  authIdCharacteristics,

  /// Ensures that the configuration is written or retrieved in normalized fashion
  final pulumi.Input<bool?>? normalize,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authIdCharacteristics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiShieldAuthIdCharacteristic>,
            List<Map<String, dynamic>>
          >(
            authIdCharacteristics,
            (value) =>
                pulumi.Input.encodeList<
                  ApiShieldAuthIdCharacteristic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'normalize': ?normalize,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authIdCharacteristics: pulumi.decodeOptionalInput(
        map['authIdCharacteristics'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiShieldAuthIdCharacteristic.fromMap,
        ),
      ),
      normalize: pulumi.decodeOptionalInput(
        map['normalize'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
