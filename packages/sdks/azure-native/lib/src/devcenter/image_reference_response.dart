// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image reference information
class const ImageReferenceResponse({
  /// The actual version of the image after use. When id references a gallery image latest version, this will indicate the actual version in use.
  required final pulumi.Input<String> exactVersion,

  /// Image ID, or Image version ID. When Image ID is provided, its latest version will be used.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exactVersion': exactVersion, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactVersion: pulumi.decodeInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
