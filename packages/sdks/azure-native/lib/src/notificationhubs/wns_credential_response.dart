// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub WnsCredential.
class const WnsCredentialResponse({
  /// Ges or sets the WNS Certificate Key.
  final pulumi.Input<String?>? certificateKey,

  /// Gets or sets the package ID for this credential.
  final pulumi.Input<String?>? packageSid,

  /// Gets or sets the secret key.
  final pulumi.Input<String?>? secretKey,

  /// Gets or sets the Windows Live endpoint.
  final pulumi.Input<String?>? windowsLiveEndpoint,

  /// Gets or sets the WNS Certificate.
  final pulumi.Input<String?>? wnsCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKey': ?certificateKey,
      'packageSid': ?packageSid,
      'secretKey': ?secretKey,
      'windowsLiveEndpoint': ?windowsLiveEndpoint,
      'wnsCertificate': ?wnsCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKey: pulumi.decodeOptionalInput(
        map['certificateKey'],
        pulumi.decodeString,
      ),
      packageSid: pulumi.decodeOptionalInput(
        map['packageSid'],
        pulumi.decodeString,
      ),
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
      windowsLiveEndpoint: pulumi.decodeOptionalInput(
        map['windowsLiveEndpoint'],
        pulumi.decodeString,
      ),
      wnsCertificate: pulumi.decodeOptionalInput(
        map['wnsCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
