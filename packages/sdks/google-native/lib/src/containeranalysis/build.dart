// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_signature_containeranalysis_v1beta1.dart';

/// Note holding the version of the provider's builder and the signature of the provenance message in the build details occurrence.
class const Build({
  /// Immutable. Version of the builder which produced this build.
  required final pulumi.Input<String> builderVersion,

  /// Signature of the build in occurrences pointing to this build note containing build details.
  final pulumi.Input<BuildSignatureContaineranalysisV1beta1?>? signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderVersion': builderVersion,
      'signature':
          ?pulumi.Input.mapOptionalInputValue<
            BuildSignatureContaineranalysisV1beta1,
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
      signature: pulumi.decodeOptionalObjectInput(
        map['signature'],
        BuildSignatureContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
