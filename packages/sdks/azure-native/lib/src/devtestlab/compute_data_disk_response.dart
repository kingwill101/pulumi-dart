// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A data disks attached to a virtual machine.
class const ComputeDataDiskResponse({
  /// Gets data disk size in GiB.
  final pulumi.Input<int?>? diskSizeGiB,

  /// When backed by a blob, the URI of underlying blob.
  final pulumi.Input<String?>? diskUri,

  /// When backed by managed disk, this is the ID of the compute disk resource.
  final pulumi.Input<String?>? managedDiskId,

  /// Gets data disk name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGiB': ?diskSizeGiB,
      'diskUri': ?diskUri,
      'managedDiskId': ?managedDiskId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGiB: pulumi.decodeOptionalInput(
        map['diskSizeGiB'],
        pulumi.decodeInt,
      ),
      diskUri: pulumi.decodeOptionalInput(map['diskUri'], pulumi.decodeString),
      managedDiskId: pulumi.decodeOptionalInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
