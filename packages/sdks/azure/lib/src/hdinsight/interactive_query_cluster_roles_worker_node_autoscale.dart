// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interactive_query_cluster_roles_worker_node_autoscale_recurrence.dart';

class const InteractiveQueryClusterRolesWorkerNodeAutoscale({
  /// A `recurrence` block as defined below.
  final pulumi.Input<
    InteractiveQueryClusterRolesWorkerNodeAutoscaleRecurrence?
  >?
  recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterRolesWorkerNodeAutoscaleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        InteractiveQueryClusterRolesWorkerNodeAutoscaleRecurrence.fromMap,
      ),
    );
  }
}
