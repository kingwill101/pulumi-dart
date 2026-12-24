// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigMostPopularConfig({
  /// The time window of which the engine is queried at training and
  /// prediction time. Positive integers only. The value translates to the
  /// last X days of events. Currently required for the `most-popular-items`
  /// engine.
  final pulumi.Input<int?>? timeWindowDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeWindowDays': ?timeWindowDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeWindowDays: pulumi.decodeOptionalInput(
        map['timeWindowDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
