// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMetastoreServiceScalingConfigAutoscalingConfigLimitConfig({
  /// The maximum scaling factor that the service will autoscale to. The default value is 6.0.
  required final pulumi.Input<double> maxScalingFactor,

  /// The minimum scaling factor that the service will autoscale to. The default value is 0.1.
  required final pulumi.Input<double> minScalingFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxScalingFactor': maxScalingFactor,
      'minScalingFactor': minScalingFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxScalingFactor: pulumi.decodeInput(
        map['maxScalingFactor'],
        pulumi.decodeNumber,
      ),
      minScalingFactor: pulumi.decodeInput(
        map['minScalingFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
