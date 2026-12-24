// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set of software artifacts that the attestation applies to. Each element represents a single software artifact.
class const SubjectResponseContaineranalysisV1beta1({
  /// `"": ""` Algorithms can be e.g. sha256, sha512 See https://github.com/in-toto/attestation/blob/main/spec/field_types.md#DigestSet
  required final pulumi.Input<Map<String, String>> digest,

  /// Identifier to distinguish this artifact from others within the subject.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': digest, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
