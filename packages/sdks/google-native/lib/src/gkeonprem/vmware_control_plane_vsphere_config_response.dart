// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies control plane node config.
class const VmwareControlPlaneVsphereConfigResponse({
  /// The Vsphere datastore used by the control plane Node.
  required final pulumi.Input<String> datastore,

  /// The Vsphere storage policy used by the control plane Node.
  required final pulumi.Input<String> storagePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastore': datastore,
      'storagePolicyName': storagePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastore: pulumi.decodeInput(map['datastore'], pulumi.decodeString),
      storagePolicyName: pulumi.decodeInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
