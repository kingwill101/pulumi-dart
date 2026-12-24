// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A predicate which describes the SBOM being referenced.
class const SbomReferenceIntotoPredicateResponseContaineranalysisV1alpha1({
  /// A map of algorithm to digest of the contents of the SBOM.
  required final pulumi.Input<Map<String, String>> digest,

  /// The location of the SBOM.
  required final pulumi.Input<String> location,

  /// The mime type of the SBOM.
  required final pulumi.Input<String> mimeType,

  /// The person or system referring this predicate to the consumer.
  required final pulumi.Input<String> referrerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': digest,
      'location': location,
      'mimeType': mimeType,
      'referrerId': referrerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
      referrerId: pulumi.decodeInput(map['referrerId'], pulumi.decodeString),
    );
  }
}
