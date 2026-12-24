// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains fields that are required to perform Apple-specific integrity checks.
class const GoogleCloudRecaptchaenterpriseV1AppleDeveloperIdResponse({
  /// The Apple developer key ID (10-character string).
  required final pulumi.Input<String> keyId,

  /// Input only. A private key (downloaded as a text file with a .p8 file extension) generated for your Apple Developer account. Ensure that Apple DeviceCheck is enabled for the private key.
  required final pulumi.Input<String> privateKey,

  /// The Apple team ID (10-character string) owning the provisioning profile used to build your application.
  required final pulumi.Input<String> teamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'privateKey': privateKey,
      'teamId': teamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
    );
  }
}
