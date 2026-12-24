// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the entity that executed the recipe, which is trusted to have correctly performed the operation and populated this provenance.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaBuilder({
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
