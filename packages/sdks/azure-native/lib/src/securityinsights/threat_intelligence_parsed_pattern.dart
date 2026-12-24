// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_intelligence_parsed_pattern_type_value.dart';

/// Describes parsed pattern entity
class const ThreatIntelligenceParsedPattern({
  /// Pattern type key
  final pulumi.Input<String?>? patternTypeKey,

  /// Pattern type keys
  final pulumi.Input<List<ThreatIntelligenceParsedPatternTypeValue>?>?
  patternTypeValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'patternTypeKey': ?patternTypeKey,
      'patternTypeValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceParsedPatternTypeValue>,
            List<Map<String, dynamic>>
          >(
            patternTypeValues,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceParsedPatternTypeValue,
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
          ThreatIntelligenceParsedPatternTypeValue.fromMap,
        ),
      ),
    );
  }
}
