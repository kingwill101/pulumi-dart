// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fingerprint.dart';

/// Basis describes the base image portion (Note) of the DockerImage relationship. Linked occurrences are derived from this or an equivalent image via: FROM Or an equivalent reference, e.g., a tag of the resource_url.
class const ImageNote({
  /// Immutable. The fingerprint of the base image.
  required final pulumi.Input<Fingerprint> fingerprint,

  /// Immutable. The resource_url for the resource representing the basis of associated occurrence images.
  required final pulumi.Input<String> resourceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint':
          pulumi.Input.mapInputValue<Fingerprint, Map<String, dynamic>>(
            fingerprint,
            (value) => value.toMap(),
          ),
      'resourceUrl': resourceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeObjectInput(
        map['fingerprint'],
        Fingerprint.fromMap,
      ),
      resourceUrl: pulumi.decodeInput(map['resourceUrl'], pulumi.decodeString),
    );
  }
}
