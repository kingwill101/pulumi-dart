// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_web_implicit_grant.dart';

class const ApplicationWeb({
  /// Home page or landing page of the application.
  final pulumi.Input<String?>? homepageUrl,

  /// An `implicitGrant` block as documented above.
  final pulumi.Input<ApplicationWebImplicitGrant?>? implicitGrant,

  /// The URL that will be used by Microsoft's authorization service to sign out a user using front-channel, back-channel or SAML logout protocols.
  final pulumi.Input<String?>? logoutUrl,

  /// A set of URLs where user tokens are sent for sign-in, or the redirect URIs where OAuth 2.0 authorization codes and access tokens are sent. Must be a valid `http` URL or a URN.
  final pulumi.Input<List<String>?>? redirectUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'homepageUrl': ?homepageUrl,
      'implicitGrant':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationWebImplicitGrant,
            Map<String, dynamic>
          >(implicitGrant, (value) => value.toMap()),
      'logoutUrl': ?logoutUrl,
      'redirectUris': ?redirectUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      homepageUrl: pulumi.decodeOptionalInput(
        map['homepageUrl'],
        pulumi.decodeString,
      ),
      implicitGrant: pulumi.decodeOptionalObjectInput(
        map['implicitGrant'],
        ApplicationWebImplicitGrant.fromMap,
      ),
      logoutUrl: pulumi.decodeOptionalInput(
        map['logoutUrl'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
