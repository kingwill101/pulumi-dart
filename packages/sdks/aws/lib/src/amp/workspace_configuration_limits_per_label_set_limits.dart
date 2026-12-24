// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceConfigurationLimitsPerLabelSetLimits({
  /// Maximum number of active time series that can be ingested for metrics matching the label set.
  required final pulumi.Input<int> maxSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxSeries': maxSeries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSeries: pulumi.decodeInput(map['maxSeries'], pulumi.decodeInt),
    );
  }
}
