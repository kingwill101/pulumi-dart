// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement security settings.
class const AS2SecuritySettingsResponse({
  /// The value indicating whether to enable NRR for inbound decoded messages.
  required final pulumi.Input<bool> enableNRRForInboundDecodedMessages,

  /// The value indicating whether to enable NRR for inbound encoded messages.
  required final pulumi.Input<bool> enableNRRForInboundEncodedMessages,

  /// The value indicating whether to enable NRR for inbound MDN.
  required final pulumi.Input<bool> enableNRRForInboundMDN,

  /// The value indicating whether to enable NRR for outbound decoded messages.
  required final pulumi.Input<bool> enableNRRForOutboundDecodedMessages,

  /// The value indicating whether to enable NRR for outbound encoded messages.
  required final pulumi.Input<bool> enableNRRForOutboundEncodedMessages,

  /// The value indicating whether to enable NRR for outbound MDN.
  required final pulumi.Input<bool> enableNRRForOutboundMDN,

  /// The name of the encryption certificate.
  final pulumi.Input<String?>? encryptionCertificateName,

  /// The value indicating whether to send or request a MDN.
  required final pulumi.Input<bool> overrideGroupSigningCertificate,

  /// The Sha2 algorithm format. Valid values are Sha2, ShaHashSize, ShaHyphenHashSize, Sha2UnderscoreHashSize.
  final pulumi.Input<String?>? sha2AlgorithmFormat,

  /// The name of the signing certificate.
  final pulumi.Input<String?>? signingCertificateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNRRForInboundDecodedMessages': enableNRRForInboundDecodedMessages,
      'enableNRRForInboundEncodedMessages': enableNRRForInboundEncodedMessages,
      'enableNRRForInboundMDN': enableNRRForInboundMDN,
      'enableNRRForOutboundDecodedMessages':
          enableNRRForOutboundDecodedMessages,
      'enableNRRForOutboundEncodedMessages':
          enableNRRForOutboundEncodedMessages,
      'enableNRRForOutboundMDN': enableNRRForOutboundMDN,
      'encryptionCertificateName': ?encryptionCertificateName,
      'overrideGroupSigningCertificate': overrideGroupSigningCertificate,
      'sha2AlgorithmFormat': ?sha2AlgorithmFormat,
      'signingCertificateName': ?signingCertificateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableNRRForInboundDecodedMessages: pulumi.decodeInput(
        map['enableNRRForInboundDecodedMessages'],
        pulumi.decodeBool,
      ),
      enableNRRForInboundEncodedMessages: pulumi.decodeInput(
        map['enableNRRForInboundEncodedMessages'],
        pulumi.decodeBool,
      ),
      enableNRRForInboundMDN: pulumi.decodeInput(
        map['enableNRRForInboundMDN'],
        pulumi.decodeBool,
      ),
      enableNRRForOutboundDecodedMessages: pulumi.decodeInput(
        map['enableNRRForOutboundDecodedMessages'],
        pulumi.decodeBool,
      ),
      enableNRRForOutboundEncodedMessages: pulumi.decodeInput(
        map['enableNRRForOutboundEncodedMessages'],
        pulumi.decodeBool,
      ),
      enableNRRForOutboundMDN: pulumi.decodeInput(
        map['enableNRRForOutboundMDN'],
        pulumi.decodeBool,
      ),
      encryptionCertificateName: pulumi.decodeOptionalInput(
        map['encryptionCertificateName'],
        pulumi.decodeString,
      ),
      overrideGroupSigningCertificate: pulumi.decodeInput(
        map['overrideGroupSigningCertificate'],
        pulumi.decodeBool,
      ),
      sha2AlgorithmFormat: pulumi.decodeOptionalInput(
        map['sha2AlgorithmFormat'],
        pulumi.decodeString,
      ),
      signingCertificateName: pulumi.decodeOptionalInput(
        map['signingCertificateName'],
        pulumi.decodeString,
      ),
    );
  }
}
