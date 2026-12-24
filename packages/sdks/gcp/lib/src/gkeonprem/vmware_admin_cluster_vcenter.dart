// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterVcenter({
  /// The vCenter IP address.
  final pulumi.Input<String?>? address,

  /// Contains the vCenter CA certificate public key for SSL verification.
  final pulumi.Input<String?>? caCertData,

  /// The name of the vCenter cluster for the admin cluster.
  final pulumi.Input<String?>? cluster,

  /// The name of the virtual machine disk (VMDK) for the admin cluster.
  final pulumi.Input<String?>? dataDisk,

  /// The name of the vCenter datacenter for the admin cluster.
  final pulumi.Input<String?>? datacenter,

  /// The name of the vCenter datastore for the admin cluster.
  final pulumi.Input<String?>? datastore,

  /// The name of the vCenter folder for the admin cluster.
  final pulumi.Input<String?>? folder,

  /// The name of the vCenter resource pool for the admin cluster.
  final pulumi.Input<String?>? resourcePool,

  /// The name of the vCenter storage policy for the user cluster.
  final pulumi.Input<String?>? storagePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'caCertData': ?caCertData,
      'cluster': ?cluster,
      'dataDisk': ?dataDisk,
      'datacenter': ?datacenter,
      'datastore': ?datastore,
      'folder': ?folder,
      'resourcePool': ?resourcePool,
      'storagePolicyName': ?storagePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      caCertData: pulumi.decodeOptionalInput(
        map['caCertData'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      dataDisk: pulumi.decodeOptionalInput(
        map['dataDisk'],
        pulumi.decodeString,
      ),
      datacenter: pulumi.decodeOptionalInput(
        map['datacenter'],
        pulumi.decodeString,
      ),
      datastore: pulumi.decodeOptionalInput(
        map['datastore'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      resourcePool: pulumi.decodeOptionalInput(
        map['resourcePool'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeOptionalInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
