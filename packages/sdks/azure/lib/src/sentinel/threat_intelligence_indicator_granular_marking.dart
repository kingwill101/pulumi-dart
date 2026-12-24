// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreatIntelligenceIndicatorGranularMarking({
  /// The language of granular marking of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? language,

  /// The reference of the granular marking of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? markingRef,

  /// A list of selectors of the granular marking of the Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? selectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'language': ?language,
      'markingRef': ?markingRef,
      'selectors': ?selectors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      markingRef: pulumi.decodeOptionalInput(
        map['markingRef'],
        pulumi.decodeString,
      ),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
