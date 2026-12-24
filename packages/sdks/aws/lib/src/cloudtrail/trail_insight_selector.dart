// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrailInsightSelector({
  /// Type of insights to log on a trail. Valid values are: `ApiCallRateInsight` and `ApiErrorRateInsight`.
  required final pulumi.Input<String> insightType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'insightType': insightType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightType: pulumi.decodeInput(map['insightType'], pulumi.decodeString),
    );
  }
}
