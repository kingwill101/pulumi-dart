// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_get_vminstance_guest_agent_args_doc}
/// Arguments for getVMInstanceGuestAgent.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_get_vminstance_guest_agent_args_doc}
class const GetVMInstanceGuestAgentArgs({
  /// The fully qualified Azure Resource manager identifier of the Hybrid Compute machine resource to be extended.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceUri': resourceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
