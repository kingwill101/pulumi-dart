// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_auth_id_characteristic.dart';

/// {@template pulumi_index_api_shield_api_shield_args_doc}
/// The set of arguments for ApiShield.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_api_shield_args_doc}
class const ApiShieldArgs({
  required final pulumi.Input<List<ApiShieldAuthIdCharacteristic>>
  authIdCharacteristics,

  /// Ensures that the configuration is written or retrieved in normalized fashion
  final pulumi.Input<bool?>? normalize,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authIdCharacteristics':
          pulumi.Input.mapInputValue<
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
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authIdCharacteristics: pulumi.decodeInput(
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
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
