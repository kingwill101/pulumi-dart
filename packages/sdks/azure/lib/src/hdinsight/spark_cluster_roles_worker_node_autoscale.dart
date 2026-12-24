// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_cluster_roles_worker_node_autoscale_capacity.dart';
import 'spark_cluster_roles_worker_node_autoscale_recurrence.dart';

class const SparkClusterRolesWorkerNodeAutoscale({
  /// A `capacity` block as defined below.
  final pulumi.Input<SparkClusterRolesWorkerNodeAutoscaleCapacity?>? capacity,

  /// A `recurrence` block as defined below.
  ///
  /// &gt; **Note:** Either a `capacity` or `recurrence` block must be specified - but not both.
  final pulumi.Input<SparkClusterRolesWorkerNodeAutoscaleRecurrence?>?
  recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterRolesWorkerNodeAutoscaleCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterRolesWorkerNodeAutoscaleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        SparkClusterRolesWorkerNodeAutoscaleCapacity.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        SparkClusterRolesWorkerNodeAutoscaleRecurrence.fromMap,
      ),
    );
  }
}
