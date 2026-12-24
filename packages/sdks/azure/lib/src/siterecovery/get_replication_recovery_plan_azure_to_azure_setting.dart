// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReplicationRecoveryPlanAzureToAzureSetting({
  required final pulumi.Input<String> primaryEdgeZone,
  required final pulumi.Input<String> primaryZone,
  required final pulumi.Input<String> recoveryEdgeZone,
  required final pulumi.Input<String> recoveryZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryEdgeZone': primaryEdgeZone,
      'primaryZone': primaryZone,
      'recoveryEdgeZone': recoveryEdgeZone,
      'recoveryZone': recoveryZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryEdgeZone: pulumi.decodeInput(
        map['primaryEdgeZone'],
        pulumi.decodeString,
      ),
      primaryZone: pulumi.decodeInput(map['primaryZone'], pulumi.decodeString),
      recoveryEdgeZone: pulumi.decodeInput(
        map['recoveryEdgeZone'],
        pulumi.decodeString,
      ),
      recoveryZone: pulumi.decodeInput(
        map['recoveryZone'],
        pulumi.decodeString,
      ),
    );
  }
}
