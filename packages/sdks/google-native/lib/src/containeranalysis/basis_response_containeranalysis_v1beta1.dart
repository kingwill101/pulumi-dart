// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fingerprint_response_containeranalysis_v1beta1.dart';

/// Basis describes the base image portion (Note) of the DockerImage relationship. Linked occurrences are derived from this or an equivalent image via: FROM Or an equivalent reference, e.g. a tag of the resource_url.
class const BasisResponseContaineranalysisV1beta1({
  /// Immutable. The fingerprint of the base image.
  required final pulumi.Input<FingerprintResponseContaineranalysisV1beta1>
  fingerprint,

  /// Immutable. The resource_url for the resource representing the basis of associated occurrence images.
  required final pulumi.Input<String> resourceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint':
          pulumi.Input.mapInputValue<
            FingerprintResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(fingerprint, (value) => value.toMap()),
      'resourceUrl': resourceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeObjectInput(
        map['fingerprint'],
        FingerprintResponseContaineranalysisV1beta1.fromMap,
      ),
      resourceUrl: pulumi.decodeInput(map['resourceUrl'], pulumi.decodeString),
    );
  }
}
