// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_principal_app_role.dart';
import 'get_service_principal_feature.dart';
import 'get_service_principal_feature_tag.dart';
import 'get_service_principal_oauth2_permission_scope.dart';
import 'get_service_principal_saml_single_sign_on.dart';

/// Result data returned by getServicePrincipal.
class const GetServicePrincipalResult({
  /// Whether the service principal account is enabled.
  final bool? accountEnabled,

  /// A list of alternative names, used to retrieve service principals by subscription, identify resource group and full resource ids for managed identities.
  final List<String>? alternativeNames,

  /// Whether this service principal requires an app role assignment to a user or group before Azure AD will issue a user or access token to the application.
  final bool? appRoleAssignmentRequired,

  /// A mapping of app role values to app role IDs, as published by the associated application, intended to be useful when referencing app roles in other resources in your configuration.
  final Map<String, String>? appRoleIds,

  /// A list of app roles published by the associated application, as documented below. For more information [official documentation](https://docs.microsoft.com/en-us/azure/architecture/multitenant-identity/app-roles).
  final List<GetServicePrincipalAppRole>? appRoles,

  /// The tenant ID where the associated application is registered.
  final String? applicationTenantId,

  /// The client ID of the application associated with this service principal.
  final String? clientId,

  /// Permission help text that appears in the admin app assignment and consent experiences.
  final String? description,

  /// Display name for the permission that appears in the admin consent and app assignment experiences.
  final String? displayName,
  final List<GetServicePrincipalFeatureTag>? featureTags,

  /// A `features` block as described below.
  final List<GetServicePrincipalFeature>? features,

  /// Home page or landing page of the associated application.
  final String? homepageUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The URL where the service provider redirects the user to Azure AD to authenticate. Azure AD uses the URL to launch the application from Microsoft 365 or the Azure AD My Apps.
  final String? loginUrl,

  /// The URL that will be used by Microsoft's authorization service to logout an user using OpenId Connect front-channel, back-channel or SAML logout protocols, taken from the associated application.
  final String? logoutUrl,

  /// A free text field to capture information about the service principal, typically used for operational purposes.
  final String? notes,

  /// A list of email addresses where Azure AD sends a notification when the active certificate is near the expiration date. This is only for the certificates used to sign the SAML token issued for Azure AD Gallery applications.
  final List<String>? notificationEmailAddresses,

  /// A mapping of OAuth2.0 permission scope values to scope IDs, as exposed by the associated application, intended to be useful when referencing permission scopes in other resources in your configuration.
  final Map<String, String>? oauth2PermissionScopeIds,

  /// A collection of OAuth 2.0 delegated permissions exposed by the associated application. Each permission is covered by an `oauth2PermissionScopes` block as documented below.
  final List<GetServicePrincipalOauth2PermissionScope>? oauth2PermissionScopes,

  /// The object ID of the service principal.
  final String? objectId,

  /// The single sign-on mode configured for this application. Azure AD uses the preferred single sign-on mode to launch the application from Microsoft 365 or the Azure AD My Apps.
  final String? preferredSingleSignOnMode,

  /// A list of URLs where user tokens are sent for sign-in with the associated application, or the redirect URIs where OAuth 2.0 authorization codes and access tokens are sent for the associated application.
  final List<String>? redirectUris,

  /// The URL where the service exposes SAML metadata for federation.
  final String? samlMetadataUrl,

  /// A `samlSingleSignOn` block as documented below.
  final List<GetServicePrincipalSamlSingleSignOn>? samlSingleSignOns,

  /// A list of identifier URI(s), copied over from the associated application.
  final List<String>? servicePrincipalNames,

  /// The Microsoft account types that are supported for the associated application. Possible values include `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`.
  final String? signInAudience,

  /// A list of tags applied to the service principal.
  final List<String>? tags,

  /// Whether this delegated permission should be considered safe for non-admin users to consent to on behalf of themselves, or whether an administrator should be required for consent to the permissions. Possible values are `User` or `Admin`.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEnabled': ?accountEnabled,
      'alternativeNames': ?alternativeNames,
      'appRoleAssignmentRequired': ?appRoleAssignmentRequired,
      'appRoleIds': ?appRoleIds,
      'appRoles': ?switch (appRoles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalAppRole,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'applicationTenantId': ?applicationTenantId,
      'clientId': ?clientId,
      'description': ?description,
      'displayName': ?displayName,
      'featureTags': ?switch (featureTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalFeatureTag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'features': ?switch (features) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalFeature,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'homepageUrl': ?homepageUrl,
      'id': ?id,
      'loginUrl': ?loginUrl,
      'logoutUrl': ?logoutUrl,
      'notes': ?notes,
      'notificationEmailAddresses': ?notificationEmailAddresses,
      'oauth2PermissionScopeIds': ?oauth2PermissionScopeIds,
      'oauth2PermissionScopes': ?switch (oauth2PermissionScopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalOauth2PermissionScope,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'objectId': ?objectId,
      'preferredSingleSignOnMode': ?preferredSingleSignOnMode,
      'redirectUris': ?redirectUris,
      'samlMetadataUrl': ?samlMetadataUrl,
      'samlSingleSignOns': ?switch (samlSingleSignOns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalSamlSingleSignOn,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'servicePrincipalNames': ?servicePrincipalNames,
      'signInAudience': ?signInAudience,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEnabled: pulumi.decodeOptional(
        map['accountEnabled'],
        pulumi.decodeBool,
      ),
      alternativeNames: pulumi.decodeOptional(
        map['alternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appRoleAssignmentRequired: pulumi.decodeOptional(
        map['appRoleAssignmentRequired'],
        pulumi.decodeBool,
      ),
      appRoleIds: pulumi.decodeOptional(
        map['appRoleIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appRoles: pulumi.decodeOptional(
        map['appRoles'],
        (value) =>
            pulumi.decodeObjectList(value, GetServicePrincipalAppRole.fromMap),
      ),
      applicationTenantId: pulumi.decodeOptional(
        map['applicationTenantId'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      featureTags: pulumi.decodeOptional(
        map['featureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServicePrincipalFeatureTag.fromMap,
        ),
      ),
      features: pulumi.decodeOptional(
        map['features'],
        (value) =>
            pulumi.decodeObjectList(value, GetServicePrincipalFeature.fromMap),
      ),
      homepageUrl: pulumi.decodeOptional(
        map['homepageUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loginUrl: pulumi.decodeOptional(map['loginUrl'], pulumi.decodeString),
      logoutUrl: pulumi.decodeOptional(map['logoutUrl'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      notificationEmailAddresses: pulumi.decodeOptional(
        map['notificationEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      oauth2PermissionScopeIds: pulumi.decodeOptional(
        map['oauth2PermissionScopeIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      oauth2PermissionScopes: pulumi.decodeOptional(
        map['oauth2PermissionScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServicePrincipalOauth2PermissionScope.fromMap,
        ),
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      preferredSingleSignOnMode: pulumi.decodeOptional(
        map['preferredSingleSignOnMode'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptional(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      samlMetadataUrl: pulumi.decodeOptional(
        map['samlMetadataUrl'],
        pulumi.decodeString,
      ),
      samlSingleSignOns: pulumi.decodeOptional(
        map['samlSingleSignOns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServicePrincipalSamlSingleSignOn.fromMap,
        ),
      ),
      servicePrincipalNames: pulumi.decodeOptional(
        map['servicePrincipalNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signInAudience: pulumi.decodeOptional(
        map['signInAudience'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
