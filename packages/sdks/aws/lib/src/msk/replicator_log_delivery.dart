// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_log_delivery_replicator_log_delivery.dart';

class const ReplicatorLogDelivery({
  /// Configuration block for replicator log delivery. See `replicatorLogDelivery` Block below.
  final pulumi.Input<ReplicatorLogDeliveryReplicatorLogDelivery?>?
  replicatorLogDelivery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicatorLogDelivery':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorLogDeliveryReplicatorLogDelivery,
            Map<String, dynamic>
          >(replicatorLogDelivery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicatorLogDelivery: pulumi.decodeOptionalObjectInput(
        map['replicatorLogDelivery'],
        ReplicatorLogDeliveryReplicatorLogDelivery.fromMap,
      ),
    );
  }
}
