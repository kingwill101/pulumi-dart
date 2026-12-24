// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_roles_worker_node_autoscale_capacity.dart';
import 'hadoop_cluster_roles_worker_node_autoscale_recurrence.dart';

class const HadoopClusterRolesWorkerNodeAutoscale({
  /// A `capacity` block as defined below.
  final pulumi.Input<HadoopClusterRolesWorkerNodeAutoscaleCapacity?>? capacity,

  /// A `recurrence` block as defined below.
  ///
  /// &gt; **Note:** Either a `capacity` or `recurrence` block must be specified - but not both.
  final pulumi.Input<HadoopClusterRolesWorkerNodeAutoscaleRecurrence?>?
  recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterRolesWorkerNodeAutoscaleCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterRolesWorkerNodeAutoscaleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        HadoopClusterRolesWorkerNodeAutoscaleCapacity.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        HadoopClusterRolesWorkerNodeAutoscaleRecurrence.fromMap,
      ),
    );
  }
}
