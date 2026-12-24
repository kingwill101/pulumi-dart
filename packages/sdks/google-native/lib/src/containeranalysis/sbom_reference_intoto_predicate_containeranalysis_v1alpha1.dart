// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A predicate which describes the SBOM being referenced.
class const SbomReferenceIntotoPredicateContaineranalysisV1alpha1({
  /// A map of algorithm to digest of the contents of the SBOM.
  final pulumi.Input<Map<String, String>?>? digest,

  /// The location of the SBOM.
  final pulumi.Input<String?>? location,

  /// The mime type of the SBOM.
  final pulumi.Input<String?>? mimeType,

  /// The person or system referring this predicate to the consumer.
  final pulumi.Input<String?>? referrerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'location': ?location,
      'mimeType': ?mimeType,
      'referrerId': ?referrerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      referrerId: pulumi.decodeOptionalInput(
        map['referrerId'],
        pulumi.decodeString,
      ),
    );
  }
}
