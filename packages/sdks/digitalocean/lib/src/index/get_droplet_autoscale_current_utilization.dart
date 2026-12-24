// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDropletAutoscaleCurrentUtilization({
  /// Average CPU utilization
  required final pulumi.Input<double> cpu,

  /// Average Memory utilization
  required final pulumi.Input<double> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'memory': memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeNumber),
    );
  }
}
