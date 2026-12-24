// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of an Azure VM disk.
class const AzureDiskDetailsResponseVmmigrationV1alpha1({
  /// Azure disk ID.
  required final pulumi.Input<String> diskId,

  /// The ordinal number of the disk.
  required final pulumi.Input<int> diskNumber,

  /// Size in GB.
  required final pulumi.Input<String> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': diskId,
      'diskNumber': diskNumber,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskNumber: pulumi.decodeInput(map['diskNumber'], pulumi.decodeInt),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeString),
    );
  }
}
