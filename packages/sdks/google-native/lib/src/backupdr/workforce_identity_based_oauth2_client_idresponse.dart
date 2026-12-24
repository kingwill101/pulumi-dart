// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OAuth Client ID depending on the Workforce Identity i.e. either 1p or 3p,
class const WorkforceIdentityBasedOAuth2ClientIDResponse({
  /// First party OAuth Client ID for Google Identities.
  required final pulumi.Input<String> firstPartyOauth2ClientId,

  /// Third party OAuth Client ID for External Identity Providers.
  required final pulumi.Input<String> thirdPartyOauth2ClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstPartyOauth2ClientId': firstPartyOauth2ClientId,
      'thirdPartyOauth2ClientId': thirdPartyOauth2ClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstPartyOauth2ClientId: pulumi.decodeInput(
        map['firstPartyOauth2ClientId'],
        pulumi.decodeString,
      ),
      thirdPartyOauth2ClientId: pulumi.decodeInput(
        map['thirdPartyOauth2ClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
