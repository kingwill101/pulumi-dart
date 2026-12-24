// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterWorkerProfile({
  /// The resource ID of an associated disk encryption set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The internal OS disk size of the worker Virtual Machines in GB. Changing this forces a new resource to be created.
  required final pulumi.Input<int> diskSizeGb,

  /// Whether worker virtual machines are encrypted at host. Defaults to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `encryptionAtHostEnabled` is only available for certain VM sizes and the `EncryptionAtHost` feature must be enabled for your subscription. Please see the [Azure documentation](https://learn.microsoft.com/azure/virtual-machines/disks-enable-host-based-encryption-portal?tabs=azure-powershell) for more information.
  final pulumi.Input<bool?>? encryptionAtHostEnabled,

  /// The initial number of worker nodes which should exist in the cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<int> nodeCount,

  /// The ID of the subnet where worker nodes will be hosted. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// The size of the Virtual Machines for the worker nodes. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskSizeGb': diskSizeGb,
      'encryptionAtHostEnabled': ?encryptionAtHostEnabled,
      'nodeCount': nodeCount,
      'subnetId': subnetId,
      'vmSize': vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      encryptionAtHostEnabled: pulumi.decodeOptionalInput(
        map['encryptionAtHostEnabled'],
        pulumi.decodeBool,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
