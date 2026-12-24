// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'precursor_rule.dart';

/// {@template pulumi_index_precursor_precursor_args_doc}
/// The set of arguments for Precursor.
/// {@endtemplate}
/// {@macro pulumi_index_precursor_precursor_args_doc}
class const PrecursorArgs({
  /// Controls Precursor detection for the zone. `off` disables detection,
  /// `monitor` records detections without affecting bot scores, and `arm`
  /// allows detections to affect bot scores.
  /// Available values: "off", "monitor", "arm".
  final pulumi.Input<String?>? mode,

  /// The ordered list of Precursor rules for the zone.
  final pulumi.Input<List<PrecursorRule>?>? rules,

  /// Whether Precursor shows an interstitial when it takes action on a
  /// request.
  final pulumi.Input<bool?>? showInterstitial,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrecursorRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<PrecursorRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'showInterstitial': ?showInterstitial,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, PrecursorRule.fromMap),
      ),
      showInterstitial: pulumi.decodeOptionalInput(
        map['showInterstitial'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
