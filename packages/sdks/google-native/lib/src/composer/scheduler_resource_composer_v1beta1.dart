// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow schedulers.
class const SchedulerResourceComposerV1beta1({
  /// Optional. The number of schedulers.
  final pulumi.Input<int?>? count,

  /// Optional. CPU request and limit for a single Airflow scheduler replica.
  final pulumi.Input<double?>? cpu,

  /// Optional. Memory (GB) request and limit for a single Airflow scheduler replica.
  final pulumi.Input<double?>? memoryGb,

  /// Optional. Storage (GB) request and limit for a single Airflow scheduler replica.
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
