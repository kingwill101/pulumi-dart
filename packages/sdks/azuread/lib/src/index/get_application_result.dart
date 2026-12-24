// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_api.dart';
import 'get_application_app_role.dart';
import 'get_application_feature_tag.dart';
import 'get_application_optional_claim.dart';
import 'get_application_public_client.dart';
import 'get_application_required_resource_access.dart';
import 'get_application_single_page_application.dart';
import 'get_application_web.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// An `api` block as documented below.
  final List<GetApplicationApi>? apis,

  /// A mapping of app role values to app role IDs, intended to be useful when referencing app roles in other resources in your configuration.
  final Map<String, String>? appRoleIds,

  /// A collection of `appRole` blocks as documented below. For more information see [official documentation on Application Roles](https://docs.microsoft.com/en-us/azure/architecture/multitenant-identity/app-roles).
  final List<GetApplicationAppRole>? appRoles,

  /// The Client ID for the application.
  final String? clientId,

  /// Description of the app role that appears when the role is being assigned and, if the role functions as an application permissions, during the consent experiences.
  final String? description,

  /// Specifies whether this application supports device authentication without a user.
  final bool? deviceOnlyAuthEnabled,

  /// Whether Microsoft has disabled the registered application. If the application is disabled, this will be a string indicating the status/reason, e.g. `DisabledDueToViolationOfServicesAgreement`
  final String? disabledByMicrosoft,

  /// Display name for the app role that appears during app role assignment and in consent experiences.
  final String? displayName,

  /// The fallback application type as public client, such as an installed application running on a mobile device.
  final bool? fallbackPublicClientEnabled,

  /// A `features` block as described below.
  final List<GetApplicationFeatureTag>? featureTags,

  /// The `groups` claim issued in a user or OAuth 2.0 access token that the app expects.
  final List<String>? groupMembershipClaims,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identifierUri,

  /// A list of user-defined URI(s) that uniquely identify a Web application within it's Azure AD tenant, or within a verified custom domain if the application is multi-tenant.
  final List<String>? identifierUris,

  /// CDN URL to the application's logo.
  final String? logoUrl,

  /// URL of the application's marketing page.
  final String? marketingUrl,

  /// User-specified notes relevant for the management of the application.
  final String? notes,

  /// A mapping of OAuth2.0 permission scope values to scope IDs, intended to be useful when referencing permission scopes in other resources in your configuration.
  final Map<String, String>? oauth2PermissionScopeIds,

  /// Specifies whether, as part of OAuth 2.0 token requests, Azure AD allows POST requests, as opposed to GET requests. When `false`, only GET requests are allowed.
  final bool? oauth2PostResponseRequired,

  /// The application's object ID.
  final String? objectId,

  /// An `optionalClaims` block as documented below.
  final List<GetApplicationOptionalClaim>? optionalClaims,

  /// A list of object IDs of principals that are assigned ownership of the application.
  final List<String>? owners,

  /// URL of the application's privacy statement.
  final String? privacyStatementUrl,

  /// A `publicClient` block as documented below.
  final List<GetApplicationPublicClient>? publicClients,

  /// The verified publisher domain for the application.
  final String? publisherDomain,

  /// A collection of `requiredResourceAccess` blocks as documented below.
  final List<GetApplicationRequiredResourceAccess>? requiredResourceAccesses,

  /// References application context information from a Service or Asset Management database.
  final String? serviceManagementReference,

  /// The Microsoft account types that are supported for the current application. One of `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`.
  final String? signInAudience,

  /// A `singlePageApplication` block as documented below.
  final List<GetApplicationSinglePageApplication>? singlePageApplications,

  /// URL of the application's support page.
  final String? supportUrl,

  /// A list of tags applied to the application.
  final List<String>? tags,

  /// URL of the application's terms of service statement.
  final String? termsOfServiceUrl,

  /// A `web` block as documented below.
  final List<GetApplicationWeb>? webs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apis': ?switch (apis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetApplicationApi, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'appRoleIds': ?appRoleIds,
      'appRoles': ?switch (appRoles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetApplicationAppRole, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'clientId': ?clientId,
      'description': ?description,
      'deviceOnlyAuthEnabled': ?deviceOnlyAuthEnabled,
      'disabledByMicrosoft': ?disabledByMicrosoft,
      'displayName': ?displayName,
      'fallbackPublicClientEnabled': ?fallbackPublicClientEnabled,
      'featureTags': ?switch (featureTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationFeatureTag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'groupMembershipClaims': ?groupMembershipClaims,
      'id': ?id,
      'identifierUri': ?identifierUri,
      'identifierUris': ?identifierUris,
      'logoUrl': ?logoUrl,
      'marketingUrl': ?marketingUrl,
      'notes': ?notes,
      'oauth2PermissionScopeIds': ?oauth2PermissionScopeIds,
      'oauth2PostResponseRequired': ?oauth2PostResponseRequired,
      'objectId': ?objectId,
      'optionalClaims': ?switch (optionalClaims) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationOptionalClaim,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'owners': ?owners,
      'privacyStatementUrl': ?privacyStatementUrl,
      'publicClients': ?switch (publicClients) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationPublicClient,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publisherDomain': ?publisherDomain,
      'requiredResourceAccesses': ?switch (requiredResourceAccesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationRequiredResourceAccess,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceManagementReference': ?serviceManagementReference,
      'signInAudience': ?signInAudience,
      'singlePageApplications': ?switch (singlePageApplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationSinglePageApplication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'supportUrl': ?supportUrl,
      'tags': ?tags,
      'termsOfServiceUrl': ?termsOfServiceUrl,
      'webs': ?switch (webs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetApplicationWeb, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apis: pulumi.decodeOptional(
        map['apis'],
        (value) => pulumi.decodeObjectList(value, GetApplicationApi.fromMap),
      ),
      appRoleIds: pulumi.decodeOptional(
        map['appRoleIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appRoles: pulumi.decodeOptional(
        map['appRoles'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationAppRole.fromMap),
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      deviceOnlyAuthEnabled: pulumi.decodeOptional(
        map['deviceOnlyAuthEnabled'],
        pulumi.decodeBool,
      ),
      disabledByMicrosoft: pulumi.decodeOptional(
        map['disabledByMicrosoft'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      fallbackPublicClientEnabled: pulumi.decodeOptional(
        map['fallbackPublicClientEnabled'],
        pulumi.decodeBool,
      ),
      featureTags: pulumi.decodeOptional(
        map['featureTags'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationFeatureTag.fromMap),
      ),
      groupMembershipClaims: pulumi.decodeOptional(
        map['groupMembershipClaims'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifierUri: pulumi.decodeOptional(
        map['identifierUri'],
        pulumi.decodeString,
      ),
      identifierUris: pulumi.decodeOptional(
        map['identifierUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logoUrl: pulumi.decodeOptional(map['logoUrl'], pulumi.decodeString),
      marketingUrl: pulumi.decodeOptional(
        map['marketingUrl'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      oauth2PermissionScopeIds: pulumi.decodeOptional(
        map['oauth2PermissionScopeIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      oauth2PostResponseRequired: pulumi.decodeOptional(
        map['oauth2PostResponseRequired'],
        pulumi.decodeBool,
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      optionalClaims: pulumi.decodeOptional(
        map['optionalClaims'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationOptionalClaim.fromMap),
      ),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privacyStatementUrl: pulumi.decodeOptional(
        map['privacyStatementUrl'],
        pulumi.decodeString,
      ),
      publicClients: pulumi.decodeOptional(
        map['publicClients'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationPublicClient.fromMap),
      ),
      publisherDomain: pulumi.decodeOptional(
        map['publisherDomain'],
        pulumi.decodeString,
      ),
      requiredResourceAccesses: pulumi.decodeOptional(
        map['requiredResourceAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationRequiredResourceAccess.fromMap,
        ),
      ),
      serviceManagementReference: pulumi.decodeOptional(
        map['serviceManagementReference'],
        pulumi.decodeString,
      ),
      signInAudience: pulumi.decodeOptional(
        map['signInAudience'],
        pulumi.decodeString,
      ),
      singlePageApplications: pulumi.decodeOptional(
        map['singlePageApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationSinglePageApplication.fromMap,
        ),
      ),
      supportUrl: pulumi.decodeOptional(map['supportUrl'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      termsOfServiceUrl: pulumi.decodeOptional(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
      webs: pulumi.decodeOptional(
        map['webs'],
        (value) => pulumi.decodeObjectList(value, GetApplicationWeb.fromMap),
      ),
    );
  }
}
