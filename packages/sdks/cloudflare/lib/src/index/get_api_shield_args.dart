// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_get_api_shield_args_doc}
/// Arguments for getApiShield.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_get_api_shield_args_doc}
class const GetApiShieldArgs({
  /// Ensures that the configuration is written or retrieved in normalized fashion
  final pulumi.Input<bool?>? normalize,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'normalize': ?normalize, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      normalize: pulumi.decodeOptionalInput(
        map['normalize'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
