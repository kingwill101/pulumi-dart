// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Gallery resources.
class const GalleryState({
  /// Specifies the ID of the Dev Center within which this Dev Center Gallery should exist. Changing this forces a new Dev Center Gallery to be created.
  final pulumi.Input<String?>? devCenterId,

  /// Specifies the name of this Dev Center Gallery. Changing this forces a new Dev Center Gallery to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Shared Gallery which should be connected to the Dev Center Gallery. Changing this forces a new Dev Center Gallery to be created.
  final pulumi.Input<String?>? sharedGalleryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': ?devCenterId,
      'name': ?name,
      'sharedGalleryId': ?sharedGalleryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeOptionalInput(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sharedGalleryId: pulumi.decodeOptionalInput(
        map['sharedGalleryId'],
        pulumi.decodeString,
      ),
    );
  }
}
