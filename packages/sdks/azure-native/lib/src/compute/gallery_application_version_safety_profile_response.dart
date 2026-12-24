// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The safety profile of the Gallery Application Version.
class const GalleryApplicationVersionSafetyProfileResponse({
  /// Indicates whether or not removing this Gallery Image Version from replicated regions is allowed.
  final pulumi.Input<bool?>? allowDeletionOfReplicatedLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDeletionOfReplicatedLocations': ?allowDeletionOfReplicatedLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDeletionOfReplicatedLocations: pulumi.decodeOptionalInput(
        map['allowDeletionOfReplicatedLocations'],
        pulumi.decodeBool,
      ),
    );
  }
}
