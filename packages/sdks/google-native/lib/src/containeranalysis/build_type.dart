// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_signature.dart';

/// Note holding the version of the provider's builder and the signature of the provenance message in linked BuildDetails.
class const BuildType({
  /// Version of the builder which produced this Note.
  final pulumi.Input<String?>? builderVersion,

  /// Signature of the build in Occurrences pointing to the Note containing this `BuilderDetails`.
  final pulumi.Input<BuildSignature?>? signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderVersion': ?builderVersion,
      'signature':
          ?pulumi.Input.mapOptionalInputValue<
            BuildSignature,
            Map<String, dynamic>
          >(signature, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderVersion: pulumi.decodeOptionalInput(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptionalObjectInput(
        map['signature'],
        BuildSignature.fromMap,
      ),
    );
  }
}
