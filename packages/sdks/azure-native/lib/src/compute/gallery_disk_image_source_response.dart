// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source for the disk image.
class const GalleryDiskImageSourceResponse({
  /// The id of the gallery artifact version source.
  final pulumi.Input<String?>? id,

  /// The Storage Account Id that contains the vhd blob being used as a source for this artifact version.
  final pulumi.Input<String?>? storageAccountId,

  /// The uri of the gallery artifact version source. Currently used to specify vhd/blob source.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'storageAccountId': ?storageAccountId,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
