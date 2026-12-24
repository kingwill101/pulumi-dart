// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Publisher contains information about the publisher of this Note.
class const PublisherResponseContaineranalysisV1alpha1({
  /// Provides information about the authority of the issuing party to release the document, in particular, the party's constituency and responsibilities or other obligations.
  required final pulumi.Input<String> issuingAuthority,

  /// Name of the publisher. Examples: 'Google', 'Google Cloud Platform'.
  required final pulumi.Input<String> name,

  /// The context or namespace. Contains a URL which is under control of the issuing party and can be used as a globally unique identifier for that issuing party. Example: https://csaf.io
  required final pulumi.Input<String> publisherNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuingAuthority': issuingAuthority,
      'name': name,
      'publisherNamespace': publisherNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuingAuthority: pulumi.decodeInput(
        map['issuingAuthority'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publisherNamespace: pulumi.decodeInput(
        map['publisherNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
