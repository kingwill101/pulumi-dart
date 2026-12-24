// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate chains needed to verify the attestation. Certificates in chains are PEM-encoded and are ordered based on https://tools.ietf.org/html/rfc5246#section-7.4.2.
class const CertificateChainsResponse({
  /// Cavium certificate chain corresponding to the attestation.
  required final pulumi.Input<List<String>> caviumCerts,

  /// Google card certificate chain corresponding to the attestation.
  required final pulumi.Input<List<String>> googleCardCerts,

  /// Google partition certificate chain corresponding to the attestation.
  required final pulumi.Input<List<String>> googlePartitionCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caviumCerts': caviumCerts,
      'googleCardCerts': googleCardCerts,
      'googlePartitionCerts': googlePartitionCerts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caviumCerts: pulumi.decodeInput(
        map['caviumCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googleCardCerts: pulumi.decodeInput(
        map['googleCardCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googlePartitionCerts: pulumi.decodeInput(
        map['googlePartitionCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
