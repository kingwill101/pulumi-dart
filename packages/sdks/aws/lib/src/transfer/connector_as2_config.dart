// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorAs2Config({
  /// Whether AS2 file is compressed. The valid values are ZLIB and DISABLED.
  required final pulumi.Input<String> compression,

  /// Algorithm that is used to encrypt the file. The valid values are AES128_CBC | AES192_CBC | AES256_CBC | NONE.
  required final pulumi.Input<String> encryptionAlgorithm,

  /// Unique identifier for the AS2 local profile.
  required final pulumi.Input<String> localProfileId,

  /// Determines, for outbound requests, if a partner response for transfers is synchronous or asynchronous. The valid values are SYNC and NONE.
  required final pulumi.Input<String> mdnResponse,

  /// Signing algorithm for the MDN response. The valid values are SHA256 | SHA384 | SHA512 | SHA1 | NONE | DEFAULT.
  final pulumi.Input<String?>? mdnSigningAlgorithm,

  /// Subject HTTP header attribute used in AS2 messages that are being sent with the connector.
  final pulumi.Input<String?>? messageSubject,

  /// Unique identifier for the AS2 partner profile.
  required final pulumi.Input<String> partnerProfileId,

  /// Algorithm that is used to sign AS2 messages sent with the connector. The valid values are SHA256 | SHA384 | SHA512 | SHA1 | NONE .
  required final pulumi.Input<String> signingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': compression,
      'encryptionAlgorithm': encryptionAlgorithm,
      'localProfileId': localProfileId,
      'mdnResponse': mdnResponse,
      'mdnSigningAlgorithm': ?mdnSigningAlgorithm,
      'messageSubject': ?messageSubject,
      'partnerProfileId': partnerProfileId,
      'signingAlgorithm': signingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      localProfileId: pulumi.decodeInput(
        map['localProfileId'],
        pulumi.decodeString,
      ),
      mdnResponse: pulumi.decodeInput(map['mdnResponse'], pulumi.decodeString),
      mdnSigningAlgorithm: pulumi.decodeOptionalInput(
        map['mdnSigningAlgorithm'],
        pulumi.decodeString,
      ),
      messageSubject: pulumi.decodeOptionalInput(
        map['messageSubject'],
        pulumi.decodeString,
      ),
      partnerProfileId: pulumi.decodeInput(
        map['partnerProfileId'],
        pulumi.decodeString,
      ),
      signingAlgorithm: pulumi.decodeInput(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
