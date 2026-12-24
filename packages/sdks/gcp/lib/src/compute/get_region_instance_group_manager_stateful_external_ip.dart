// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceGroupManagerStatefulExternalIp({
  /// A value that prescribes what should happen to an associated static Address resource when a VM instance is permanently deleted. The available options are NEVER and ON_PERMANENT_INSTANCE_DELETION. NEVER - detach the IP when the VM is deleted, but do not delete the address resource. ON_PERMANENT_INSTANCE_DELETION will delete the stateful address when the VM is permanently deleted from the instance group. The default is NEVER.
  required final pulumi.Input<String> deleteRule,

  /// The network interface name
  required final pulumi.Input<String> interfaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteRule': deleteRule,
      'interfaceName': interfaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteRule: pulumi.decodeInput(map['deleteRule'], pulumi.decodeString),
      interfaceName: pulumi.decodeInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
