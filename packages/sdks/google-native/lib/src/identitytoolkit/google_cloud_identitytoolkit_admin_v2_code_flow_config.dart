// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional config for Apple for code flow.
class const GoogleCloudIdentitytoolkitAdminV2CodeFlowConfig({
  /// Key ID for the private key.
  final pulumi.Input<String?>? keyId,

  /// Private key used for signing the client secret JWT.
  final pulumi.Input<String?>? privateKey,

  /// Apple Developer Team ID.
  final pulumi.Input<String?>? teamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': ?keyId,
      'privateKey': ?privateKey,
      'teamId': ?teamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
    );
  }
}
