// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_intelligence_indicator_parsed_pattern_pattern_type_value.dart';

class const ThreatIntelligenceIndicatorParsedPattern({
  /// The type key of parsed pattern.
  final pulumi.Input<String?>? patternTypeKey,

  /// A `patternTypeValues` block as defined below.
  final pulumi.Input<
    List<ThreatIntelligenceIndicatorParsedPatternPatternTypeValue>?
  >?
  patternTypeValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'patternTypeKey': ?patternTypeKey,
      'patternTypeValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceIndicatorParsedPatternPatternTypeValue>,
            List<Map<String, dynamic>>
          >(
            patternTypeValues,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceIndicatorParsedPatternPatternTypeValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      patternTypeKey: pulumi.decodeOptionalInput(
        map['patternTypeKey'],
        pulumi.decodeString,
      ),
      patternTypeValues: pulumi.decodeOptionalInput(
        map['patternTypeValues'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceIndicatorParsedPatternPatternTypeValue.fromMap,
        ),
      ),
    );
  }
}
