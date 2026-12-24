// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of a Vmware VM disk.
class const VmwareDiskDetailsResponseVmmigrationV1alpha1({
  /// The ordinal number of the disk.
  required final pulumi.Input<int> diskNumber,

  /// The disk label.
  required final pulumi.Input<String> label,

  /// Size in GB.
  required final pulumi.Input<String> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskNumber': diskNumber,
      'label': label,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskNumber: pulumi.decodeInput(map['diskNumber'], pulumi.decodeInt),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeString),
    );
  }
}
