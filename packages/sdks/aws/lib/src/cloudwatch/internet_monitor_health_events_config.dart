// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InternetMonitorHealthEventsConfig({
  /// The health event threshold percentage set for availability scores.
  final pulumi.Input<double?>? availabilityScoreThreshold,

  /// The health event threshold percentage set for performance scores.
  final pulumi.Input<double?>? performanceScoreThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityScoreThreshold': ?availabilityScoreThreshold,
      'performanceScoreThreshold': ?performanceScoreThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityScoreThreshold: pulumi.decodeOptionalInput(
        map['availabilityScoreThreshold'],
        pulumi.decodeNumber,
      ),
      performanceScoreThreshold: pulumi.decodeOptionalInput(
        map['performanceScoreThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
