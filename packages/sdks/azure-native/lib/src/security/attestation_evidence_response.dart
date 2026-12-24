// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe the properties of a assignment attestation
class const AttestationEvidenceResponse({
  /// The description of the evidence
  final pulumi.Input<String?>? description,

  /// The source url of the evidence
  final pulumi.Input<String?>? sourceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'sourceUrl': ?sourceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      sourceUrl: pulumi.decodeOptionalInput(
        map['sourceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
