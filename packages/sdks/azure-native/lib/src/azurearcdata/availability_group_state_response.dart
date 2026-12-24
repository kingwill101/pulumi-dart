// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specifications of the availability group state
class const AvailabilityGroupStateResponse({
  /// Current Always On availability groups role of the availability group replica.
  required final pulumi.Input<String> availabilityGroupReplicaRole,

  /// Whether a secondary replica is currently connected to the primary replica.
  required final pulumi.Input<String> connectedStateDescription,

  /// Text description of the last connection error of the availability group replica.
  required final pulumi.Input<String> lastConnectErrorDescription,

  /// Date and time timestamp indicating when the last connect error occurred.
  required final pulumi.Input<String> lastConnectErrorTimestamp,

  /// Current operational state of the availability group replica
  required final pulumi.Input<String> operationalStateDescription,

  /// Recovery health of the availability group replica.
  required final pulumi.Input<String> recoveryHealthDescription,

  /// Reflects a rollup of the database synchronization state (synchronization_state) of all joined availability databases (also known as replicas) and the availability mode of the replica (synchronous-commit or asynchronous-commit mode). The rollup will reflect the least healthy accumulated state the databases on the replica.
  required final pulumi.Input<String> synchronizationHealthDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupReplicaRole': availabilityGroupReplicaRole,
      'connectedStateDescription': connectedStateDescription,
      'lastConnectErrorDescription': lastConnectErrorDescription,
      'lastConnectErrorTimestamp': lastConnectErrorTimestamp,
      'operationalStateDescription': operationalStateDescription,
      'recoveryHealthDescription': recoveryHealthDescription,
      'synchronizationHealthDescription': synchronizationHealthDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupReplicaRole: pulumi.decodeInput(
        map['availabilityGroupReplicaRole'],
        pulumi.decodeString,
      ),
      connectedStateDescription: pulumi.decodeInput(
        map['connectedStateDescription'],
        pulumi.decodeString,
      ),
      lastConnectErrorDescription: pulumi.decodeInput(
        map['lastConnectErrorDescription'],
        pulumi.decodeString,
      ),
      lastConnectErrorTimestamp: pulumi.decodeInput(
        map['lastConnectErrorTimestamp'],
        pulumi.decodeString,
      ),
      operationalStateDescription: pulumi.decodeInput(
        map['operationalStateDescription'],
        pulumi.decodeString,
      ),
      recoveryHealthDescription: pulumi.decodeInput(
        map['recoveryHealthDescription'],
        pulumi.decodeString,
      ),
      synchronizationHealthDescription: pulumi.decodeInput(
        map['synchronizationHealthDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
