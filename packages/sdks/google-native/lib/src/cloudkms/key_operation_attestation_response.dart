// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_chains_response.dart';

/// Contains an HSM-generated attestation about a key operation. For more information, see [Verifying attestations] (https://cloud.google.com/kms/docs/attest-key).
class const KeyOperationAttestationResponse({
  /// The certificate chains needed to validate the attestation
  required final pulumi.Input<CertificateChainsResponse> certChains,

  /// The attestation data provided by the HSM when the key operation was performed.
  required final pulumi.Input<String> content,

  /// The format of the attestation data.
  required final pulumi.Input<String> format,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certChains':
          pulumi.Input.mapInputValue<
            CertificateChainsResponse,
            Map<String, dynamic>
          >(certChains, (value) => value.toMap()),
      'content': content,
      'format': format,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certChains: pulumi.decodeObjectInput(
        map['certChains'],
        CertificateChainsResponse.fromMap,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
    );
  }
}
