// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_signature_response.dart';

/// Note holding the version of the provider's builder and the signature of the provenance message in linked BuildDetails.
class const BuildTypeResponse({
  /// Version of the builder which produced this Note.
  required final pulumi.Input<String> builderVersion,

  /// Signature of the build in Occurrences pointing to the Note containing this `BuilderDetails`.
  required final pulumi.Input<BuildSignatureResponse> signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderVersion': builderVersion,
      'signature':
          pulumi.Input.mapInputValue<
            BuildSignatureResponse,
            Map<String, dynamic>
          >(signature, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderVersion: pulumi.decodeInput(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeObjectInput(
        map['signature'],
        BuildSignatureResponse.fromMap,
      ),
    );
  }
}
