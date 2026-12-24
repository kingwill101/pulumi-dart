// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies control plane node config.
class const VmwareControlPlaneVsphereConfig({
  /// The Vsphere datastore used by the control plane Node.
  final pulumi.Input<String?>? datastore,

  /// The Vsphere storage policy used by the control plane Node.
  final pulumi.Input<String?>? storagePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastore': ?datastore,
      'storagePolicyName': ?storagePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastore: pulumi.decodeOptionalInput(
        map['datastore'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeOptionalInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
