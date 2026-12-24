// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_signer_info_response.dart';

/// Represents the signing key.
class const SigningKeyResponse({
  /// The delegation signer information.
  required final pulumi.Input<List<DelegationSignerInfoResponse>>
  delegationSignerInfo,

  /// The flags specifies how the key is used.
  required final pulumi.Input<int> flags,

  /// The key tag value of the DNSKEY Resource Record.
  required final pulumi.Input<int> keyTag,

  /// The protocol value. The value is always 3.
  required final pulumi.Input<int> protocol,

  /// The public key, represented as a Base64 encoding.
  required final pulumi.Input<String> publicKey,

  /// The security algorithm type represents the standard security algorithm number of the DNSKEY Resource Record. See: https://www.iana.org/assignments/dns-sec-alg-numbers/dns-sec-alg-numbers.xhtml
  required final pulumi.Input<int> securityAlgorithmType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegationSignerInfo':
          pulumi.Input.mapInputValue<
            List<DelegationSignerInfoResponse>,
            List<Map<String, dynamic>>
          >(
            delegationSignerInfo,
            (value) =>
                pulumi.Input.encodeList<
                  DelegationSignerInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'flags': flags,
      'keyTag': keyTag,
      'protocol': protocol,
      'publicKey': publicKey,
      'securityAlgorithmType': securityAlgorithmType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegationSignerInfo: pulumi.decodeInput(
        map['delegationSignerInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          DelegationSignerInfoResponse.fromMap,
        ),
      ),
      flags: pulumi.decodeInput(map['flags'], pulumi.decodeInt),
      keyTag: pulumi.decodeInput(map['keyTag'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeInt),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      securityAlgorithmType: pulumi.decodeInput(
        map['securityAlgorithmType'],
        pulumi.decodeInt,
      ),
    );
  }
}
