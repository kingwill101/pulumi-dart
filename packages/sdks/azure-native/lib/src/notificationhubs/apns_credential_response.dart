// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub ApnsCredential.
class const ApnsCredentialResponse({
  /// Gets or sets the APNS certificate.
  final pulumi.Input<String?>? apnsCertificate,

  /// Gets or sets the issuer (iss) registered claim key, whose value is
  /// your 10-character Team ID, obtained from your developer account
  final pulumi.Input<String?>? appId,

  /// Gets or sets the name of the application
  final pulumi.Input<String?>? appName,

  /// Gets or sets the certificate key.
  final pulumi.Input<String?>? certificateKey,

  /// Gets or sets the endpoint of this credential.
  required final pulumi.Input<String> endpoint,

  /// Gets or sets a 10-character key identifier (kid) key, obtained from
  /// your developer account
  final pulumi.Input<String?>? keyId,

  /// Gets or sets the APNS certificate Thumbprint
  final pulumi.Input<String?>? thumbprint,

  /// Gets or sets provider Authentication Token, obtained through your
  /// developer account
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apnsCertificate': ?apnsCertificate,
      'appId': ?appId,
      'appName': ?appName,
      'certificateKey': ?certificateKey,
      'endpoint': endpoint,
      'keyId': ?keyId,
      'thumbprint': ?thumbprint,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apnsCertificate: pulumi.decodeOptionalInput(
        map['apnsCertificate'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      certificateKey: pulumi.decodeOptionalInput(
        map['certificateKey'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
