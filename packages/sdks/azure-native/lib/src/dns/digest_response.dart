// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A digest.
class const DigestResponse({
  /// The digest algorithm type represents the standard digest algorithm number used to construct the digest. See: https://www.iana.org/assignments/ds-rr-types/ds-rr-types.xhtml
  final pulumi.Input<int?>? algorithmType,

  /// The digest value is a cryptographic hash value of the referenced DNSKEY Resource Record.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'algorithmType': ?algorithmType, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithmType: pulumi.decodeOptionalInput(
        map['algorithmType'],
        pulumi.decodeInt,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
