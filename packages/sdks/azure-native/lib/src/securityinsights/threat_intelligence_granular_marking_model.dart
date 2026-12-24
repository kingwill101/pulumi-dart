// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes threat granular marking model entity
class const ThreatIntelligenceGranularMarkingModel({
  /// Language granular marking model
  final pulumi.Input<String?>? language,

  /// marking reference granular marking model
  final pulumi.Input<int?>? markingRef,

  /// granular marking model selectors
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
        pulumi.decodeInt,
      ),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
