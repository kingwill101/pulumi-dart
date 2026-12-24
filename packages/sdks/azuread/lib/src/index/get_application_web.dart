// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_web_implicit_grant.dart';

class const GetApplicationWeb({
  /// Home page or landing page of the application.
  required final pulumi.Input<String> homepageUrl,

  /// An `implicitGrant` block as documented above.
  required final pulumi.Input<List<GetApplicationWebImplicitGrant>>
  implicitGrants,

  /// The URL that will be used by Microsoft's authorization service to sign out a user using front-channel, back-channel or SAML logout protocols.
  required final pulumi.Input<String> logoutUrl,

  /// A list of URLs where user tokens are sent for sign-in, or the redirect URIs where OAuth 2.0 authorization codes and access tokens are sent.
  required final pulumi.Input<List<String>> redirectUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'homepageUrl': homepageUrl,
      'implicitGrants':
          pulumi.Input.mapInputValue<
            List<GetApplicationWebImplicitGrant>,
            List<Map<String, dynamic>>
          >(
            implicitGrants,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationWebImplicitGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logoutUrl': logoutUrl,
      'redirectUris': redirectUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      homepageUrl: pulumi.decodeInput(map['homepageUrl'], pulumi.decodeString),
      implicitGrants: pulumi.decodeInput(
        map['implicitGrants'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationWebImplicitGrant.fromMap,
        ),
      ),
      logoutUrl: pulumi.decodeInput(map['logoutUrl'], pulumi.decodeString),
      redirectUris: pulumi.decodeInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
