// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement validation settings.
class const AS2ValidationSettingsResponse({
  /// The value indicating whether to check for certificate revocation list on receive.
  required final pulumi.Input<bool> checkCertificateRevocationListOnReceive,

  /// The value indicating whether to check for certificate revocation list on send.
  required final pulumi.Input<bool> checkCertificateRevocationListOnSend,

  /// The value indicating whether to check for duplicate message.
  required final pulumi.Input<bool> checkDuplicateMessage,

  /// The value indicating whether the message has to be compressed.
  required final pulumi.Input<bool> compressMessage,

  /// The value indicating whether the message has to be encrypted.
  required final pulumi.Input<bool> encryptMessage,

  /// The encryption algorithm.
  required final pulumi.Input<String> encryptionAlgorithm,

  /// The number of days to look back for duplicate interchange.
  required final pulumi.Input<int> interchangeDuplicatesValidityDays,

  /// The value indicating whether to override incoming message properties with those in agreement.
  required final pulumi.Input<bool> overrideMessageProperties,

  /// The value indicating whether the message has to be signed.
  required final pulumi.Input<bool> signMessage,

  /// The signing algorithm.
  final pulumi.Input<String?>? signingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkCertificateRevocationListOnReceive':
          checkCertificateRevocationListOnReceive,
      'checkCertificateRevocationListOnSend':
          checkCertificateRevocationListOnSend,
      'checkDuplicateMessage': checkDuplicateMessage,
      'compressMessage': compressMessage,
      'encryptMessage': encryptMessage,
      'encryptionAlgorithm': encryptionAlgorithm,
      'interchangeDuplicatesValidityDays': interchangeDuplicatesValidityDays,
      'overrideMessageProperties': overrideMessageProperties,
      'signMessage': signMessage,
      'signingAlgorithm': ?signingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkCertificateRevocationListOnReceive: pulumi.decodeInput(
        map['checkCertificateRevocationListOnReceive'],
        pulumi.decodeBool,
      ),
      checkCertificateRevocationListOnSend: pulumi.decodeInput(
        map['checkCertificateRevocationListOnSend'],
        pulumi.decodeBool,
      ),
      checkDuplicateMessage: pulumi.decodeInput(
        map['checkDuplicateMessage'],
        pulumi.decodeBool,
      ),
      compressMessage: pulumi.decodeInput(
        map['compressMessage'],
        pulumi.decodeBool,
      ),
      encryptMessage: pulumi.decodeInput(
        map['encryptMessage'],
        pulumi.decodeBool,
      ),
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      interchangeDuplicatesValidityDays: pulumi.decodeInput(
        map['interchangeDuplicatesValidityDays'],
        pulumi.decodeInt,
      ),
      overrideMessageProperties: pulumi.decodeInput(
        map['overrideMessageProperties'],
        pulumi.decodeBool,
      ),
      signMessage: pulumi.decodeInput(map['signMessage'], pulumi.decodeBool),
      signingAlgorithm: pulumi.decodeOptionalInput(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
