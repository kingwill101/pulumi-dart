// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties to attach new disk to the Virtual Machine.
class const AttachNewDataDiskOptionsResponse({
  /// The name of the disk to be attached.
  final pulumi.Input<String?>? diskName,

  /// Size of the disk to be attached in Gibibytes.
  final pulumi.Input<int?>? diskSizeGiB,

  /// The storage type for the disk (i.e. Standard, Premium).
  final pulumi.Input<String?>? diskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskName': ?diskName,
      'diskSizeGiB': ?diskSizeGiB,
      'diskType': ?diskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskSizeGiB: pulumi.decodeOptionalInput(
        map['diskSizeGiB'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
    );
  }
}
