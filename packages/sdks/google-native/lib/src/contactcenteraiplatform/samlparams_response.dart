// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message storing SAML params to enable Google as IDP.
class const SAMLParamsResponse({
  /// SAML certificate
  required final pulumi.Input<String> certificate,

  /// IdP field that maps to the user’s email address
  required final pulumi.Input<String> emailMapping,

  /// Entity id URL
  required final pulumi.Input<String> entityId,

  /// Single sign-on URL
  required final pulumi.Input<String> ssoUri,

  /// Email address of the first admin users.
  required final pulumi.Input<String> userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'emailMapping': emailMapping,
      'entityId': entityId,
      'ssoUri': ssoUri,
      'userEmail': userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      emailMapping: pulumi.decodeInput(
        map['emailMapping'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      ssoUri: pulumi.decodeInput(map['ssoUri'], pulumi.decodeString),
      userEmail: pulumi.decodeInput(map['userEmail'], pulumi.decodeString),
    );
  }
}
