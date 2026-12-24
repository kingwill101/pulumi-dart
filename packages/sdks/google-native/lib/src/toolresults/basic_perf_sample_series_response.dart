// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encapsulates the metadata for basic sample series represented by a line chart
class const BasicPerfSampleSeriesResponse({
  required final pulumi.Input<String> perfMetricType,
  required final pulumi.Input<String> perfUnit,
  required final pulumi.Input<String> sampleSeriesLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'perfMetricType': perfMetricType,
      'perfUnit': perfUnit,
      'sampleSeriesLabel': sampleSeriesLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perfMetricType: pulumi.decodeInput(
        map['perfMetricType'],
        pulumi.decodeString,
      ),
      perfUnit: pulumi.decodeInput(map['perfUnit'], pulumi.decodeString),
      sampleSeriesLabel: pulumi.decodeInput(
        map['sampleSeriesLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
