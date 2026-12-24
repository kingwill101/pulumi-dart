// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecommendationPreferencesUtilizationPreferenceMetricParameters({
  /// The headroom value in percentage used for the specified metric parameter. Valid values: `PERCENT_30`, `PERCENT_20`, `PERCENT_10`, `PERCENT_0`.
  required final pulumi.Input<String> headroom,

  /// The threshold value used for the specified metric parameter. You can only specify the threshold value for CPU utilization. Valid values: `P90`, `P95`, `P99_5`.
  final pulumi.Input<String?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'headroom': headroom, 'threshold': ?threshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headroom: pulumi.decodeInput(map['headroom'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeString,
      ),
    );
  }
}
