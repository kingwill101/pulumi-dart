// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMainProfile({
  /// The resource ID of an associated disk encryption set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// Whether main virtual machines are encrypted at host. Defaults to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `encryptionAtHostEnabled` is only available for certain VM sizes and the `EncryptionAtHost` feature must be enabled for your subscription. Please see the [Azure documentation](https://learn.microsoft.com/azure/virtual-machines/disks-enable-host-based-encryption-portal?tabs=azure-powershell) for more information.
  final pulumi.Input<bool?>? encryptionAtHostEnabled,

  /// The ID of the subnet where main nodes will be hosted. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// The size of the Virtual Machines for the main nodes. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'encryptionAtHostEnabled': ?encryptionAtHostEnabled,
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
      encryptionAtHostEnabled: pulumi.decodeOptionalInput(
        map['encryptionAtHostEnabled'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
