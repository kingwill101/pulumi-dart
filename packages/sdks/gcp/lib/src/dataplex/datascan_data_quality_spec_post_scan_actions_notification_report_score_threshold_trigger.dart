// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecPostScanActionsNotificationReportScoreThresholdTrigger({
  /// The score range is in [0,100].
  final pulumi.Input<double?>? scoreThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scoreThreshold': ?scoreThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scoreThreshold: pulumi.decodeOptionalInput(
        map['scoreThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
