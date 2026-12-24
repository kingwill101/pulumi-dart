// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_signature_response_containeranalysis_v1beta1.dart';

/// Note holding the version of the provider's builder and the signature of the provenance message in the build details occurrence.
class const BuildResponse({
  /// Immutable. Version of the builder which produced this build.
  required final pulumi.Input<String> builderVersion,

  /// Signature of the build in occurrences pointing to this build note containing build details.
  required final pulumi.Input<BuildSignatureResponseContaineranalysisV1beta1>
  signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderVersion': builderVersion,
      'signature':
          pulumi.Input.mapInputValue<
            BuildSignatureResponseContaineranalysisV1beta1,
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
        BuildSignatureResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
