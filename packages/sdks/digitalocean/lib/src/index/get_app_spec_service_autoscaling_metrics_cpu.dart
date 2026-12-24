// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecServiceAutoscalingMetricsCpu({
  /// The average target CPU utilization for the component.
  required final pulumi.Input<int> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'percent': percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt));
  }
}
