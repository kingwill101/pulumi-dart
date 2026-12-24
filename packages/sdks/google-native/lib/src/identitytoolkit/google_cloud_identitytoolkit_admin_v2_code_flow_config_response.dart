// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional config for Apple for code flow.
class const GoogleCloudIdentitytoolkitAdminV2CodeFlowConfigResponse({
  /// Key ID for the private key.
  required final pulumi.Input<String> keyId,

  /// Private key used for signing the client secret JWT.
  required final pulumi.Input<String> privateKey,

  /// Apple Developer Team ID.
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
