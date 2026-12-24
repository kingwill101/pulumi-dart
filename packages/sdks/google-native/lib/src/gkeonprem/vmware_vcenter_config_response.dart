// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configuration for the VMware VCenter for the user cluster.
class const VmwareVCenterConfigResponse({
  /// The vCenter IP address.
  required final pulumi.Input<String> address,

  /// Contains the vCenter CA certificate public key for SSL verification.
  required final pulumi.Input<String> caCertData,

  /// The name of the vCenter cluster for the user cluster.
  required final pulumi.Input<String> cluster,

  /// The name of the vCenter datacenter for the user cluster.
  required final pulumi.Input<String> datacenter,

  /// The name of the vCenter datastore for the user cluster.
  required final pulumi.Input<String> datastore,

  /// The name of the vCenter folder for the user cluster.
  required final pulumi.Input<String> folder,

  /// The name of the vCenter resource pool for the user cluster.
  required final pulumi.Input<String> resourcePool,

  /// The name of the vCenter storage policy for the user cluster.
  required final pulumi.Input<String> storagePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'caCertData': caCertData,
      'cluster': cluster,
      'datacenter': datacenter,
      'datastore': datastore,
      'folder': folder,
      'resourcePool': resourcePool,
      'storagePolicyName': storagePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      caCertData: pulumi.decodeInput(map['caCertData'], pulumi.decodeString),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      datacenter: pulumi.decodeInput(map['datacenter'], pulumi.decodeString),
      datastore: pulumi.decodeInput(map['datastore'], pulumi.decodeString),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      resourcePool: pulumi.decodeInput(
        map['resourcePool'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
