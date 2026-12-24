// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A piece of evidence supporting the compliance state set in the attestation.
class const AttestationEvidenceResponse({
  /// The description for this piece of evidence.
  final pulumi.Input<String?>? description,

  /// The URI location of the evidence.
  final pulumi.Input<String?>? sourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'sourceUri': ?sourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
