// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_admin_v1_workforce_pool_provider_oidc_web_sso_config_assertion_claims_behavior.dart';
import 'google_iam_admin_v1_workforce_pool_provider_oidc_web_sso_config_response_type.dart';

/// Configuration for web single sign-on for the OIDC provider.
class const GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfig({
  /// Additional scopes to request for in the OIDC authentication request on top of scopes requested by default. By default, the `openid`, `profile` and `email` scopes that are supported by the identity provider are requested. Each additional scope may be at most 256 characters. A maximum of 10 additional scopes may be configured.
  final pulumi.Input<List<String>?>? additionalScopes,

  /// The behavior for how OIDC Claims are included in the `assertion` object used for attribute mapping and attribute condition.
  required final pulumi.Input<
    GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior
  >
  assertionClaimsBehavior,

  /// The Response Type to request for in the OIDC Authorization Request for web sign-in. The `CODE` Response Type is recommended to avoid the Implicit Flow, for security reasons.
  required final pulumi.Input<
    GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType
  >
  responseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalScopes': ?additionalScopes,
      'assertionClaimsBehavior':
          pulumi.Input.mapInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior,
            String
          >(assertionClaimsBehavior, (value) => value.wireValue),
      'responseType':
          pulumi.Input.mapInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType,
            String
          >(responseType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalScopes: pulumi.decodeOptionalInput(
        map['additionalScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      assertionClaimsBehavior: pulumi.decodeEnumInput(
        map['assertionClaimsBehavior'],
        GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior
            .fromValue,
      ),
      responseType: pulumi.decodeEnumInput(
        map['responseType'],
        GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType
            .fromValue,
      ),
    );
  }
}
