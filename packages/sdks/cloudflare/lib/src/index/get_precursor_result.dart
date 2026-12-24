// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_precursor_rule.dart';

/// Result data returned by getPrecursor.
class const GetPrecursorResult({
  /// Identifier.
  final String? id,

  /// Controls Precursor detection for the zone. `off` disables detection,
  /// `monitor` records detections without affecting bot scores, and `arm`
  /// allows detections to affect bot scores.
  /// Available values: "off", "monitor", "arm".
  final String? mode,

  /// The ordered list of Precursor rules for the zone.
  final List<GetPrecursorRule>? rules,

  /// Whether Precursor shows an interstitial when it takes action on a
  /// request.
  final bool? showInterstitial,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'mode': ?mode,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrecursorRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'showInterstitial': ?showInterstitial,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetPrecursorRule.fromMap),
      ),
      showInterstitial: pulumi.decodeOptional(
        map['showInterstitial'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
