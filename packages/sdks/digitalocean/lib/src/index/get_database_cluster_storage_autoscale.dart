// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseClusterStorageAutoscale({
  /// Whether storage autoscaling is enabled for the cluster.
  required final pulumi.Input<bool> enabled,

  /// The amount of storage, in GiB, to add when autoscaling is triggered.
  required final pulumi.Input<int> incrementGib,

  /// The storage utilization percentage at which autoscaling is triggered.
  required final pulumi.Input<int> thresholdPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'incrementGib': incrementGib,
      'thresholdPercent': thresholdPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      incrementGib: pulumi.decodeInput(map['incrementGib'], pulumi.decodeInt),
      thresholdPercent: pulumi.decodeInput(
        map['thresholdPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
