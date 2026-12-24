// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachinePlacementHint({
  /// The specification of whether this hint supports affinity or anti-affinity with the referenced resources.
  required final pulumi.Input<dynamic> hintType,

  /// The resource ID of the target object that the placement hints will be checked against, e.g., the bare metal node to host the virtual machine.
  required final pulumi.Input<String> resourceId,

  /// The indicator of whether the hint is a hard or soft requirement during scheduling.
  required final pulumi.Input<dynamic> schedulingExecution,

  /// The scope for the virtual machine affinity or anti-affinity placement hint. It should always be "Machine" in the case of node affinity.
  required final pulumi.Input<dynamic> scope,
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
      hintType: pulumi.decodeInput(map['hintType'], (value) => value),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      schedulingExecution: pulumi.decodeInput(
        map['schedulingExecution'],
        (value) => value,
      ),
      scope: pulumi.decodeInput(map['scope'], (value) => value),
    );
  }
}
