// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The name and status of the failover replica.
class const InstanceFailoverReplicaResponseSqladminV1beta4({
  /// The availability status of the failover replica. A false status indicates that the failover replica is out of sync. The primary instance can only failover to the failover replica when the status is true.
  required final pulumi.Input<bool> available,

  /// The name of the failover replica. If specified at instance creation, a failover replica is created for the instance. The name doesn't include the project ID.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'available': available, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
