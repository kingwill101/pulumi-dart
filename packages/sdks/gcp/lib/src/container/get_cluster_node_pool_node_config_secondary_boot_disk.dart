// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigSecondaryBootDisk({
  /// Disk image to create the secondary boot disk from
  required final pulumi.Input<String> diskImage,

  /// Mode for how the secondary boot disk is used.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskImage': diskImage, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskImage: pulumi.decodeInput(map['diskImage'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
