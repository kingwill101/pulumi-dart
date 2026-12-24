// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetOsDiskDiffDiskSettings({
  /// Specifies the Ephemeral Disk Settings for the OS Disk. At this time the only possible value is `Local`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> option,

  /// Specifies where to store the Ephemeral Disk. Possible values are `CacheDisk` and `ResourceDisk`. Defaults to `CacheDisk`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? placement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'option': option, 'placement': ?placement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      option: pulumi.decodeInput(map['option'], pulumi.decodeString),
      placement: pulumi.decodeOptionalInput(
        map['placement'],
        pulumi.decodeString,
      ),
    );
  }
}
