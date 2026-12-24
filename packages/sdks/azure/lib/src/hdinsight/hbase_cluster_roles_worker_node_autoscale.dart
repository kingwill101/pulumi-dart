// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hbase_cluster_roles_worker_node_autoscale_recurrence.dart';

class const HBaseClusterRolesWorkerNodeAutoscale({
  /// A `recurrence` block as defined below.
  ///
  /// &gt; **Note:** Either a `capacity` or `recurrence` block must be specified - but not both.
  final pulumi.Input<HBaseClusterRolesWorkerNodeAutoscaleRecurrence?>?
  recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            HBaseClusterRolesWorkerNodeAutoscaleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        HBaseClusterRolesWorkerNodeAutoscaleRecurrence.fromMap,
      ),
    );
  }
}
