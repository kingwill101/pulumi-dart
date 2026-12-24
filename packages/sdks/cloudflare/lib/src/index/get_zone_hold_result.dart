// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZoneHold.
class const GetZoneHoldResult({
  final bool? hold,
  final String? holdAfter,

  /// Identifier.
  final String? id,
  final bool? includeSubdomains,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hold': ?hold,
      'holdAfter': ?holdAfter,
      'id': ?id,
      'includeSubdomains': ?includeSubdomains,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hold: pulumi.decodeOptional(map['hold'], pulumi.decodeBool),
      holdAfter: pulumi.decodeOptional(map['holdAfter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeSubdomains: pulumi.decodeOptional(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
