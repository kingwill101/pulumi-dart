// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGallery.
class const GetGalleryResult({
  final String? devCenterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The ID of the Shared Gallery connected to the Dev Center Gallery.
  final String? sharedGalleryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': ?devCenterId,
      'id': ?id,
      'name': ?name,
      'sharedGalleryId': ?sharedGalleryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeOptional(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sharedGalleryId: pulumi.decodeOptional(
        map['sharedGalleryId'],
        pulumi.decodeString,
      ),
    );
  }
}
