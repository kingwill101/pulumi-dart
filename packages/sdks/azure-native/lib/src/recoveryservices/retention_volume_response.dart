// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The retention details of the MT.
class const RetentionVolumeResponse({
  /// The volume capacity.
  final pulumi.Input<double?>? capacityInBytes,

  /// The free space available in this volume.
  final pulumi.Input<double?>? freeSpaceInBytes,

  /// The threshold percentage.
  final pulumi.Input<int?>? thresholdPercentage,

  /// The volume name.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': ?capacityInBytes,
      'freeSpaceInBytes': ?freeSpaceInBytes,
      'thresholdPercentage': ?thresholdPercentage,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeOptionalInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      freeSpaceInBytes: pulumi.decodeOptionalInput(
        map['freeSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      thresholdPercentage: pulumi.decodeOptionalInput(
        map['thresholdPercentage'],
        pulumi.decodeInt,
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
