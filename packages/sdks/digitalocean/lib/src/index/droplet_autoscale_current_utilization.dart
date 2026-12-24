// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DropletAutoscaleCurrentUtilization({
  /// Average CPU utilization
  final pulumi.Input<double?>? cpu,

  /// Average Memory utilization
  final pulumi.Input<double?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'memory': ?memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeNumber),
    );
  }
}
