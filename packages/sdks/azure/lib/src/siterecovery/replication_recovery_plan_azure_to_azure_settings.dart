// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationRecoveryPlanAzureToAzureSettings({
  /// The Edge Zone within the Azure Region where the VM exists. Changing this forces a new Site Recovery Replication Recovery Plan to be created.
  final pulumi.Input<String?>? primaryEdgeZone,

  /// The Availability Zone in which the VM is located. Changing this forces a new Site Recovery Replication Recovery Plan to be created.
  final pulumi.Input<String?>? primaryZone,

  /// The Edge Zone within the Azure Region where the VM is recovered. Changing this forces a new Site Recovery Replication Recovery Plan to be created.
  ///
  /// &gt; **Note:** `primaryEdgeZone` and `recoveryEdgeZone` must be specified together.
  final pulumi.Input<String?>? recoveryEdgeZone,

  /// The Availability Zone in which the VM is recovered. Changing this forces a new Site Recovery Replication Recovery Plan to be created.
  ///
  /// &gt; **Note:** `primaryZone` and `recoveryZone` must be specified together.
  final pulumi.Input<String?>? recoveryZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryEdgeZone': ?primaryEdgeZone,
      'primaryZone': ?primaryZone,
      'recoveryEdgeZone': ?recoveryEdgeZone,
      'recoveryZone': ?recoveryZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryEdgeZone: pulumi.decodeOptionalInput(
        map['primaryEdgeZone'],
        pulumi.decodeString,
      ),
      primaryZone: pulumi.decodeOptionalInput(
        map['primaryZone'],
        pulumi.decodeString,
      ),
      recoveryEdgeZone: pulumi.decodeOptionalInput(
        map['recoveryEdgeZone'],
        pulumi.decodeString,
      ),
      recoveryZone: pulumi.decodeOptionalInput(
        map['recoveryZone'],
        pulumi.decodeString,
      ),
    );
  }
}
