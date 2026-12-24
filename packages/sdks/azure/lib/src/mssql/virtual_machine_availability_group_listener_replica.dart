// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAvailabilityGroupListenerReplica({
  /// The replica commit mode for the availability group. Possible values are `Synchronous_Commit` and `Asynchronous_Commit`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> commit,

  /// The replica failover mode for the availability group. Possible values are `Manual` and `Automatic`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> failoverMode,

  /// The replica readable secondary mode for the availability group. Possible values are `No`, `Read_Only` and `All`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> readableSecondary,

  /// The replica role for the availability group. Possible values are `Primary` and `Secondary`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> role,

  /// The ID of the SQL Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sqlVirtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commit': commit,
      'failoverMode': failoverMode,
      'readableSecondary': readableSecondary,
      'role': role,
      'sqlVirtualMachineId': sqlVirtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commit: pulumi.decodeInput(map['commit'], pulumi.decodeString),
      failoverMode: pulumi.decodeInput(
        map['failoverMode'],
        pulumi.decodeString,
      ),
      readableSecondary: pulumi.decodeInput(
        map['readableSecondary'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      sqlVirtualMachineId: pulumi.decodeInput(
        map['sqlVirtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
