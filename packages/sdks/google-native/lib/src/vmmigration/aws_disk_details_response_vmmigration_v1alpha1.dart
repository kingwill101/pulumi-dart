// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of an AWS instance disk.
class const AwsDiskDetailsResponseVmmigrationV1alpha1({
  /// The ordinal number of the disk.
  required final pulumi.Input<int> diskNumber,

  /// Size in GB.
  required final pulumi.Input<String> sizeGb,

  /// AWS volume ID.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskNumber': diskNumber,
      'sizeGb': sizeGb,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskNumber: pulumi.decodeInput(map['diskNumber'], pulumi.decodeInt),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeString),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
