// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServicePrincipalsServicePrincipal({
  /// Whether the service principal account is enabled.
  required final pulumi.Input<bool> accountEnabled,

  /// Whether this service principal requires an app role assignment to a user or group before Azure AD will issue a user or access token to the application.
  required final pulumi.Input<bool> appRoleAssignmentRequired,

  /// The tenant ID where the associated application is registered.
  required final pulumi.Input<String> applicationTenantId,

  /// The application ID (client ID) for the associated application
  required final pulumi.Input<String> clientId,

  /// The display name of the application associated with this service principal.
  required final pulumi.Input<String> displayName,

  /// The object ID of the service principal.
  required final pulumi.Input<String> objectId,

  /// The single sign-on mode configured for this application. Azure AD uses the preferred single sign-on mode to launch the application from Microsoft 365 or the Azure AD My Apps.
  required final pulumi.Input<String> preferredSingleSignOnMode,

  /// The URL where the service exposes SAML metadata for federation.
  required final pulumi.Input<String> samlMetadataUrl,

  /// A list of identifier URI(s), copied over from the associated application.
  required final pulumi.Input<List<String>> servicePrincipalNames,

  /// The Microsoft account types that are supported for the associated application. Possible values include `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`.
  required final pulumi.Input<String> signInAudience,

  /// A list of tags applied to the service principal.
  required final pulumi.Input<List<String>> tags,

  /// Identifies whether the service principal represents an application or a managed identity. Possible values include `Application` or `ManagedIdentity`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEnabled': accountEnabled,
      'appRoleAssignmentRequired': appRoleAssignmentRequired,
      'applicationTenantId': applicationTenantId,
      'clientId': clientId,
      'displayName': displayName,
      'objectId': objectId,
      'preferredSingleSignOnMode': preferredSingleSignOnMode,
      'samlMetadataUrl': samlMetadataUrl,
      'servicePrincipalNames': servicePrincipalNames,
      'signInAudience': signInAudience,
      'tags': tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEnabled: pulumi.decodeInput(
        map['accountEnabled'],
        pulumi.decodeBool,
      ),
      appRoleAssignmentRequired: pulumi.decodeInput(
        map['appRoleAssignmentRequired'],
        pulumi.decodeBool,
      ),
      applicationTenantId: pulumi.decodeInput(
        map['applicationTenantId'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      preferredSingleSignOnMode: pulumi.decodeInput(
        map['preferredSingleSignOnMode'],
        pulumi.decodeString,
      ),
      samlMetadataUrl: pulumi.decodeInput(
        map['samlMetadataUrl'],
        pulumi.decodeString,
      ),
      servicePrincipalNames: pulumi.decodeInput(
        map['servicePrincipalNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signInAudience: pulumi.decodeInput(
        map['signInAudience'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
