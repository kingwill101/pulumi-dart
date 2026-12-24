// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachinePlacementHintResponse({
  /// The specification of whether this hint supports affinity or anti-affinity with the referenced resources.
  required final pulumi.Input<String> hintType,

  /// The resource ID of the target object that the placement hints will be checked against, e.g., the bare metal node to host the virtual machine.
  required final pulumi.Input<String> resourceId,

  /// The indicator of whether the hint is a hard or soft requirement during scheduling.
  required final pulumi.Input<String> schedulingExecution,

  /// The scope for the virtual machine affinity or anti-affinity placement hint. It should always be "Machine" in the case of node affinity.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hintType': hintType,
      'resourceId': resourceId,
      'schedulingExecution': schedulingExecution,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hintType: pulumi.decodeInput(map['hintType'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      schedulingExecution: pulumi.decodeInput(
        map['schedulingExecution'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
