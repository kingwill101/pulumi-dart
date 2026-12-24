// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of a single node in the instance. Nodes in an AlloyDB instance are ephemereal, they can change during update, failover, autohealing and resize operations.
class const NodeResponseAlloydbV1alpha({
  /// The private IP address of the VM e.g. "10.57.0.34".
  required final pulumi.Input<String> ip,

  /// Determined by state of the compute VM and postgres-service health. Compute VM state can have values listed in https://cloud.google.com/compute/docs/instances/instance-life-cycle and postgres-service health can have values: HEALTHY and UNHEALTHY.
  required final pulumi.Input<String> state,

  /// The Compute Engine zone of the VM e.g. "us-central1-b".
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip, 'state': state, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
