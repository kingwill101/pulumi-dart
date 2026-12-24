// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionalTieredCache.
class const GetRegionalTieredCacheResult({
  /// Whether the setting is editable.
  final bool? editable,

  /// Identifier.
  final String? id,

  /// Last time this setting was modified.
  final String? modifiedOn,

  /// Value of the Regional Tiered Cache zone setting.
  /// Available values: "on", "off".
  final String? value,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editable: pulumi.decodeOptional(map['editable'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
