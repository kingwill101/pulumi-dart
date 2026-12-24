// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message contains the JWT encryption information for the proxy server.
class const GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfoResponse({
  /// Optional. Service Account for encryption key.
  required final pulumi.Input<String> encryptionSaEmail,

  /// Optional. JWK in string.
  required final pulumi.Input<String> jwk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSaEmail': encryptionSaEmail,
      'jwk': jwk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSaEmail: pulumi.decodeInput(
        map['encryptionSaEmail'],
        pulumi.decodeString,
      ),
      jwk: pulumi.decodeInput(map['jwk'], pulumi.decodeString),
    );
  }
}
