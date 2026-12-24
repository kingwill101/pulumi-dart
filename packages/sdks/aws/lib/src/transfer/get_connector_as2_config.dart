// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectorAs2Config({
  /// Basic authentication for AS2 connector API. Returns a null value if not set.
  required final pulumi.Input<String> basicAuthSecretId,

  /// Whether AS2 file is compressed. Will be ZLIB or DISABLED
  required final pulumi.Input<String> compression,

  /// Algorithm used to encrypt file. Will be AES128_CBC or AES192_CBC or AES256_CBC or DES_EDE3_CBC or NONE.
  required final pulumi.Input<String> encryptionAlgorithm,

  /// Unique identifier for AS2 local profile.
  required final pulumi.Input<String> localProfileId,

  /// Whether outbound requests use an asynchronous response. Will be either SYNC or NONE.
  required final pulumi.Input<String> mdnResponse,

  /// Signing algorithm for MDN response. Will be SHA256 or SHA384 or SHA512 or SHA1 or NONE or DEFAULT.
  required final pulumi.Input<String> mdnSigningAlgorithm,

  /// Subject HTTP header attribute in outbound AS2 messages to the connector.
  required final pulumi.Input<String> messageSubject,

  /// Unique identifier used by connector for partner profile.
  required final pulumi.Input<String> partnerProfileId,

  /// Algorithm used for signing AS2 messages sent with the connector.
  required final pulumi.Input<String> singingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthSecretId': basicAuthSecretId,
      'compression': compression,
      'encryptionAlgorithm': encryptionAlgorithm,
      'localProfileId': localProfileId,
      'mdnResponse': mdnResponse,
      'mdnSigningAlgorithm': mdnSigningAlgorithm,
      'messageSubject': messageSubject,
      'partnerProfileId': partnerProfileId,
      'singingAlgorithm': singingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthSecretId: pulumi.decodeInput(
        map['basicAuthSecretId'],
        pulumi.decodeString,
      ),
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
      mdnSigningAlgorithm: pulumi.decodeInput(
        map['mdnSigningAlgorithm'],
        pulumi.decodeString,
      ),
      messageSubject: pulumi.decodeInput(
        map['messageSubject'],
        pulumi.decodeString,
      ),
      partnerProfileId: pulumi.decodeInput(
        map['partnerProfileId'],
        pulumi.decodeString,
      ),
      singingAlgorithm: pulumi.decodeInput(
        map['singingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
