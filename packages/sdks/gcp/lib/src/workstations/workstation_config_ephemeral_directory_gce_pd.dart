// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigEphemeralDirectoryGcePd({
  /// Type of the disk to use. Defaults to `"pd-standard"`.
  final pulumi.Input<String?>? diskType,

  /// Whether the disk is read only. If true, the disk may be shared by multiple VMs and `sourceSnapshot` must be set.
  final pulumi.Input<bool?>? readOnly,

  /// Name of the disk image to use as the source for the disk.
  /// Must be empty `sourceSnapshot` is set.
  /// Updating `sourceImage` will update content in the ephemeral directory after the workstation is restarted.
  final pulumi.Input<String?>? sourceImage,

  /// Name of the snapshot to use as the source for the disk.
  /// Must be empty if `sourceImage` is set.
  /// Must be empty if `readOnly` is false.
  /// Updating `sourceSnapshot` will update content in the ephemeral directory after the workstation is restarted.
  final pulumi.Input<String?>? sourceSnapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskType': ?diskType,
      'readOnly': ?readOnly,
      'sourceImage': ?sourceImage,
      'sourceSnapshot': ?sourceSnapshot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sourceImage: pulumi.decodeOptionalInput(
        map['sourceImage'],
        pulumi.decodeString,
      ),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
    );
  }
}
