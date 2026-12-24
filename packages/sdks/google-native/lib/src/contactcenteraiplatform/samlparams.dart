// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message storing SAML params to enable Google as IDP.
class const SAMLParams({
  /// SAML certificate
  final pulumi.Input<String?>? certificate,

  /// IdP field that maps to the user’s email address
  final pulumi.Input<String?>? emailMapping,

  /// Entity id URL
  final pulumi.Input<String?>? entityId,

  /// Single sign-on URL
  final pulumi.Input<String?>? ssoUri,

  /// Email address of the first admin users.
  final pulumi.Input<String?>? userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'emailMapping': ?emailMapping,
      'entityId': ?entityId,
      'ssoUri': ?ssoUri,
      'userEmail': ?userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      emailMapping: pulumi.decodeOptionalInput(
        map['emailMapping'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      ssoUri: pulumi.decodeOptionalInput(map['ssoUri'], pulumi.decodeString),
      userEmail: pulumi.decodeOptionalInput(
        map['userEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
