// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_id_response.dart';

/// Describes a set of X.509 extensions that may be part of some certificate issuance controls.
class const CertificateExtensionConstraintsResponse({
  /// Optional. A set of ObjectIds identifying custom X.509 extensions. Will be combined with known_extensions to determine the full set of X.509 extensions.
  required final pulumi.Input<List<ObjectIdResponse>> additionalExtensions,

  /// Optional. A set of named X.509 extensions. Will be combined with additional_extensions to determine the full set of X.509 extensions.
  required final pulumi.Input<List<String>> knownExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          pulumi.Input.mapInputValue<
            List<ObjectIdResponse>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<ObjectIdResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'knownExtensions': knownExtensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensions: pulumi.decodeInput(
        map['additionalExtensions'],
        (value) => pulumi.decodeObjectList(value, ObjectIdResponse.fromMap),
      ),
      knownExtensions: pulumi.decodeInput(
        map['knownExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
