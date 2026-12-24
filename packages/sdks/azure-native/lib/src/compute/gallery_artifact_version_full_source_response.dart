// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source of the gallery artifact version.
class const GalleryArtifactVersionFullSourceResponse({
  /// The resource Id of the source Community Gallery Image.  Only required when using Community Gallery Image as a source.
  final pulumi.Input<String?>? communityGalleryImageId,

  /// The id of the gallery artifact version source.
  final pulumi.Input<String?>? id,

  /// The resource Id of the source virtual machine.  Only required when capturing a virtual machine to source this Gallery Image Version.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryImageId': ?communityGalleryImageId,
      'id': ?id,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryImageId: pulumi.decodeOptionalInput(
        map['communityGalleryImageId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
