// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is the safety profile of the Gallery Image Version.
class const GalleryImageVersionSafetyProfile({
  /// Indicates whether or not removing this Gallery Image Version from replicated regions is allowed.
  final pulumi.Input<bool?>? allowDeletionOfReplicatedLocations,

  /// Indicates whether or not the deletion is blocked for this Gallery Image Version if its End Of Life has not expired.
  final pulumi.Input<bool?>? blockDeletionBeforeEndOfLife,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDeletionOfReplicatedLocations': ?allowDeletionOfReplicatedLocations,
      'blockDeletionBeforeEndOfLife': ?blockDeletionBeforeEndOfLife,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDeletionOfReplicatedLocations: pulumi.decodeOptionalInput(
        map['allowDeletionOfReplicatedLocations'],
        pulumi.decodeBool,
      ),
      blockDeletionBeforeEndOfLife: pulumi.decodeOptionalInput(
        map['blockDeletionBeforeEndOfLife'],
        pulumi.decodeBool,
      ),
    );
  }
}
