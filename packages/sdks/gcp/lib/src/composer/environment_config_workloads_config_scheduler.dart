// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentConfigWorkloadsConfigScheduler({
  /// The number of schedulers.
  final pulumi.Input<int?>? count,

  /// CPU request and limit for a single Airflow scheduler replica
  final pulumi.Input<double?>? cpu,

  /// Memory (GB) request and limit for a single Airflow scheduler replica.
  final pulumi.Input<double?>? memoryGb,

  /// Storage (GB) request and limit for a single Airflow scheduler replica.
  final pulumi.Input<double?>? storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'cpu': ?cpu,
      'memoryGb': ?memoryGb,
      'storageGb': ?storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      memoryGb: pulumi.decodeOptionalInput(
        map['memoryGb'],
        pulumi.decodeNumber,
      ),
      storageGb: pulumi.decodeOptionalInput(
        map['storageGb'],
        pulumi.decodeNumber,
      ),
    );
  }
}
