// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAML SP (Service Provider) configuration when the project acts as the relying party to receive and accept an authentication assertion issued by a SAML identity provider.
class const GoogleCloudIdentitytoolkitAdminV2SpConfig({
  /// Callback URI where responses from IDP are handled.
  final pulumi.Input<String?>? callbackUri,

  /// Unique identifier for all SAML entities.
  final pulumi.Input<String?>? spEntityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUri': ?callbackUri,
      'spEntityId': ?spEntityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUri: pulumi.decodeOptionalInput(
        map['callbackUri'],
        pulumi.decodeString,
      ),
      spEntityId: pulumi.decodeOptionalInput(
        map['spEntityId'],
        pulumi.decodeString,
      ),
    );
  }
}
