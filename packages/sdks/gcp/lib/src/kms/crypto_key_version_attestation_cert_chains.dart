// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CryptoKeyVersionAttestationCertChains({
  /// Cavium certificate chain corresponding to the attestation.
  final pulumi.Input<List<String>?>? caviumCerts,

  /// Google card certificate chain corresponding to the attestation.
  final pulumi.Input<List<String>?>? googleCardCerts,

  /// Google partition certificate chain corresponding to the attestation.
  final pulumi.Input<List<String>?>? googlePartitionCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caviumCerts': ?caviumCerts,
      'googleCardCerts': ?googleCardCerts,
      'googlePartitionCerts': ?googlePartitionCerts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caviumCerts: pulumi.decodeOptionalInput(
        map['caviumCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googleCardCerts: pulumi.decodeOptionalInput(
        map['googleCardCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googlePartitionCerts: pulumi.decodeOptionalInput(
        map['googlePartitionCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
