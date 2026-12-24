// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_provider_extra_attributes_oauth2_client_client_secret.dart';
import 'workforce_pool_provider_extra_attributes_oauth2_client_query_parameters.dart';

class const WorkforcePoolProviderExtraAttributesOauth2Client({
  /// Represents the IdP and type of claims that should be fetched.
  /// * AZURE_AD_GROUPS_MAIL: Used to get the user's group claims from the Azure AD identity provider using configuration provided
  /// in ExtraAttributesOAuth2Client and 'mail' property of the 'microsoft.graph.group' object is used for claim mapping.
  /// See https://learn.microsoft.com/en-us/graph/api/resources/group?view=graph-rest-1.0#properties for more details on
  /// 'microsoft.graph.group' properties. The attributes obtained from idntity provider are mapped to 'assertion.groups'.
  /// * AZURE_AD_GROUPS_ID:  Used to get the user's group claims from the Azure AD identity provider
  /// using configuration provided in ExtraAttributesOAuth2Client and 'id'
  /// property of the 'microsoft.graph.group' object is used for claim mapping. See
  /// https://learn.microsoft.com/en-us/graph/api/resources/group?view=graph-rest-1.0#properties
  /// for more details on 'microsoft.graph.group' properties. The
  /// group IDs obtained from Azure AD are present in 'assertion.groups' for
  /// OIDC providers and 'assertion.attributes.groups' for SAML providers for
  /// attribute mapping.
  /// * AZURE_AD_GROUPS_DISPLAY_NAME: Used to get the user's group claims from the Azure AD identity provider
  /// using configuration provided in ExtraAttributesOAuth2Client and 'displayName' property
  /// of the 'microsoft.graph.group' object is used for claim mapping. See
  /// https://learn.microsoft.com/en-us/graph/api/resources/group?view=graph-rest-1.0#properties
  /// for more details on 'microsoft.graph.group' properties. The
  /// group displayNames obtained from Azure AD are present in 'assertion.groups' for
  /// OIDC providers and 'assertion.attributes.groups' for SAML providers for
  /// attribute mapping. Possible values: ["AZURE_AD_GROUPS_MAIL", "AZURE_AD_GROUPS_ID", "AZURE_AD_GROUPS_DISPLAY_NAME"]
  required final pulumi.Input<String> attributesType,

  /// The OAuth 2.0 client ID for retrieving extra attributes from the identity provider. Required to get the Access Token using client credentials grant flow.
  required final pulumi.Input<String> clientId,

  /// The OAuth 2.0 client secret for retrieving extra attributes from the identity provider. Required to get the Access Token using client credentials grant flow.
  required final pulumi.Input<
    WorkforcePoolProviderExtraAttributesOauth2ClientClientSecret
  >
  clientSecret,

  /// The OIDC identity provider's issuer URI. Must be a valid URI using the 'https' scheme. Required to get the OIDC discovery document.
  required final pulumi.Input<String> issuerUri,

  /// Represents the parameters to control which claims are fetched from an IdP.
  final pulumi.Input<
    WorkforcePoolProviderExtraAttributesOauth2ClientQueryParameters?
  >?
  queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributesType': attributesType,
      'clientId': clientId,
      'clientSecret':
          pulumi.Input.mapInputValue<
            WorkforcePoolProviderExtraAttributesOauth2ClientClientSecret,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
      'issuerUri': issuerUri,
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforcePoolProviderExtraAttributesOauth2ClientQueryParameters,
            Map<String, dynamic>
          >(queryParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributesType: pulumi.decodeInput(
        map['attributesType'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeObjectInput(
        map['clientSecret'],
        WorkforcePoolProviderExtraAttributesOauth2ClientClientSecret.fromMap,
      ),
      issuerUri: pulumi.decodeInput(map['issuerUri'], pulumi.decodeString),
      queryParameters: pulumi.decodeOptionalObjectInput(
        map['queryParameters'],
        WorkforcePoolProviderExtraAttributesOauth2ClientQueryParameters.fromMap,
      ),
    );
  }
}
