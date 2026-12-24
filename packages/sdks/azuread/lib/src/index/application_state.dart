// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_api.dart';
import 'application_app_role.dart';
import 'application_feature_tag.dart';
import 'application_optional_claims.dart';
import 'application_password.dart';
import 'application_public_client.dart';
import 'application_required_resource_access.dart';
import 'application_single_page_application.dart';
import 'application_web.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// An `api` block as documented below, which configures API related settings for this application.
  final pulumi.Input<ApplicationApi?>? api,

  /// A mapping of app role values to app role IDs, intended to be useful when referencing app roles in other resources in your configuration.
  final pulumi.Input<Map<String, String>?>? appRoleIds,

  /// A collection of `appRole` blocks as documented below. For more information see [official documentation on Application Roles](https://docs.microsoft.com/en-us/azure/architecture/multitenant-identity/app-roles).
  final pulumi.Input<List<ApplicationAppRole>?>? appRoles,

  /// The Client ID for the application.
  final pulumi.Input<String?>? clientId,

  /// A description of the application, as shown to end users.
  final pulumi.Input<String?>? description,

  /// Specifies whether this application supports device authentication without a user. Defaults to `false`.
  final pulumi.Input<bool?>? deviceOnlyAuthEnabled,

  /// Whether Microsoft has disabled the registered application. If the application is disabled, this will be a string indicating the status/reason, e.g. `DisabledDueToViolationOfServicesAgreement`
  final pulumi.Input<String?>? disabledByMicrosoft,

  /// The display name for the application.
  final pulumi.Input<String?>? displayName,

  /// Specifies whether the application is a public client. Appropriate for apps using token grant flows that don't use a redirect URI. Defaults to `false`.
  final pulumi.Input<bool?>? fallbackPublicClientEnabled,

  /// A `featureTags` block as described below. Cannot be used together with the `tags` property.
  ///
  /// &gt; **Features and Tags** Features are configured for an application using tags, and are provided as a shortcut to set the corresponding magic tag value for each feature. You cannot configure `featureTags` and `tags` for an application at the same time, so if you need to assign additional custom tags it's recommended to use the `tags` property instead. Tag values also propagate to any linked service principals.
  final pulumi.Input<List<ApplicationFeatureTag>?>? featureTags,

  /// A set of strings containing membership claims issued in a user or OAuth 2.0 access token that the app expects. Possible values are `None`, `SecurityGroup`, `DirectoryRole`, `ApplicationGroup` or `All`.
  final pulumi.Input<List<String>?>? groupMembershipClaims,

  /// A set of user-defined URI(s) that uniquely identify an application within its Azure AD tenant, or within a verified custom domain if the application is multi-tenant.
  final pulumi.Input<List<String>?>? identifierUris,

  /// A logo image to upload for the application, as a raw base64-encoded string. The image should be in gif, jpeg or png format. Note that once an image has been uploaded, it is not possible to remove it without replacing it with another image.
  final pulumi.Input<String?>? logoImage,

  /// CDN URL to the application's logo, as uploaded with the `logoImage` property.
  final pulumi.Input<String?>? logoUrl,

  /// URL of the application's marketing page.
  final pulumi.Input<String?>? marketingUrl,

  /// User-specified notes relevant for the management of the application.
  final pulumi.Input<String?>? notes,

  /// A mapping of OAuth2.0 permission scope values to scope IDs, intended to be useful when referencing permission scopes in other resources in your configuration.
  final pulumi.Input<Map<String, String>?>? oauth2PermissionScopeIds,

  /// Specifies whether, as part of OAuth 2.0 token requests, Azure AD allows POST requests, as opposed to GET requests. Defaults to `false`, which specifies that only GET requests are allowed.
  final pulumi.Input<bool?>? oauth2PostResponseRequired,

  /// The application's object ID.
  final pulumi.Input<String?>? objectId,

  /// An `optionalClaims` block as documented below.
  final pulumi.Input<ApplicationOptionalClaims?>? optionalClaims,

  /// A set of object IDs of principals that will be granted ownership of the application. Supported object types are users or service principals. By default, no owners are assigned.
  ///
  /// &gt; **Ownership of Applications** It's recommended to always specify one or more application owners, including the principal being used to execute Terraform, such as in the example above.
  final pulumi.Input<List<String>?>? owners,

  /// A single `password` block as documented below. The password is generated during creation. By default, no password is generated.
  ///
  /// &gt; **Creating a Password** The `password` block supports a single password for the application, and is provided so that a password can be generated when a new application is created. This helps to make new applications available for authentication more quickly. To add additional passwords to an application, see the azuread.ApplicationPassword resource.
  final pulumi.Input<ApplicationPassword?>? password,

  /// If `true`, will return an error if an existing application is found with the same name. Defaults to `false`.
  final pulumi.Input<bool?>? preventDuplicateNames,

  /// URL of the application's privacy statement.
  final pulumi.Input<String?>? privacyStatementUrl,

  /// A `publicClient` block as documented below, which configures non-web app or non-web API application settings, for example mobile or other public clients such as an installed application running on a desktop device.
  final pulumi.Input<ApplicationPublicClient?>? publicClient,

  /// The verified publisher domain for the application.
  final pulumi.Input<String?>? publisherDomain,

  /// A collection of `requiredResourceAccess` blocks as documented below.
  final pulumi.Input<List<ApplicationRequiredResourceAccess>?>?
  requiredResourceAccesses,

  /// References application context information from a Service or Asset Management database.
  final pulumi.Input<String?>? serviceManagementReference,

  /// The Microsoft account types that are supported for the current application. Must be one of `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`. Defaults to `AzureADMyOrg`.
  ///
  /// &gt; **Changing `signInAudience` for existing applications** When updating an existing application to use a `signInAudience` value of `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`, your configuration may no longer be valid. Refer to [official documentation](https://docs.microsoft.com/en-gb/azure/active-directory/develop/supported-accounts-validation) to understand the differences in supported configurations. Where possible, the provider will attempt to validate your configuration and try to avoid applying unsupported settings to your application.
  final pulumi.Input<String?>? signInAudience,

  /// A `singlePageApplication` block as documented below, which configures single-page application (SPA) related settings for this application.
  final pulumi.Input<ApplicationSinglePageApplication?>? singlePageApplication,

  /// URL of the application's support page.
  final pulumi.Input<String?>? supportUrl,

  /// A set of tags to apply to the application for configuring specific behaviours of the application and linked service principals. Note that these are not provided for use by practitioners. Cannot be used together with the `featureTags` block.
  ///
  /// &gt; **Tags and Features** Azure Active Directory uses special tag values to configure the behaviour of applications. These can be specified using either the `tags` property or with the `featureTags` block. If you need to set any custom tag values not supported by the `featureTags` block, it's recommended to use the `tags` property. Tag values also propagate to any linked service principals.
  final pulumi.Input<List<String>?>? tags,

  /// Unique ID for a templated application in the Azure AD App Gallery, from which to create the application. Changing this forces a new resource to be created.
  ///
  /// &gt; **Tip for Gallery Applications** This resource can  be used to instantiate a gallery application, however it will also attempt to manage the properties of the resulting application. If this is not desired, consider using the azuread.ApplicationRegistration resource instead.
  final pulumi.Input<String?>? templateId,

  /// URL of the application's terms of service statement.
  final pulumi.Input<String?>? termsOfServiceUrl,

  /// A `web` block as documented below, which configures web related settings for this application.
  ///
  /// &gt; **Application Name Uniqueness** Application names are not unique within Azure Active Directory. Use the `preventDuplicateNames` argument to check for existing applications if you want to avoid name collisions.
  final pulumi.Input<ApplicationWeb?>? web,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApi,
            Map<String, dynamic>
          >(api, (value) => value.toMap()),
      'appRoleIds': ?appRoleIds,
      'appRoles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationAppRole>,
            List<Map<String, dynamic>>
          >(
            appRoles,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAppRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientId': ?clientId,
      'description': ?description,
      'deviceOnlyAuthEnabled': ?deviceOnlyAuthEnabled,
      'disabledByMicrosoft': ?disabledByMicrosoft,
      'displayName': ?displayName,
      'fallbackPublicClientEnabled': ?fallbackPublicClientEnabled,
      'featureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationFeatureTag>,
            List<Map<String, dynamic>>
          >(
            featureTags,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationFeatureTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupMembershipClaims': ?groupMembershipClaims,
      'identifierUris': ?identifierUris,
      'logoImage': ?logoImage,
      'logoUrl': ?logoUrl,
      'marketingUrl': ?marketingUrl,
      'notes': ?notes,
      'oauth2PermissionScopeIds': ?oauth2PermissionScopeIds,
      'oauth2PostResponseRequired': ?oauth2PostResponseRequired,
      'objectId': ?objectId,
      'optionalClaims':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationOptionalClaims,
            Map<String, dynamic>
          >(optionalClaims, (value) => value.toMap()),
      'owners': ?owners,
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPassword,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'preventDuplicateNames': ?preventDuplicateNames,
      'privacyStatementUrl': ?privacyStatementUrl,
      'publicClient':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPublicClient,
            Map<String, dynamic>
          >(publicClient, (value) => value.toMap()),
      'publisherDomain': ?publisherDomain,
      'requiredResourceAccesses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationRequiredResourceAccess>,
            List<Map<String, dynamic>>
          >(
            requiredResourceAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationRequiredResourceAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceManagementReference': ?serviceManagementReference,
      'signInAudience': ?signInAudience,
      'singlePageApplication':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationSinglePageApplication,
            Map<String, dynamic>
          >(singlePageApplication, (value) => value.toMap()),
      'supportUrl': ?supportUrl,
      'tags': ?tags,
      'templateId': ?templateId,
      'termsOfServiceUrl': ?termsOfServiceUrl,
      'web':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationWeb,
            Map<String, dynamic>
          >(web, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalObjectInput(map['api'], ApplicationApi.fromMap),
      appRoleIds: pulumi.decodeOptionalInput(
        map['appRoleIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appRoles: pulumi.decodeOptionalInput(
        map['appRoles'],
        (value) => pulumi.decodeObjectList(value, ApplicationAppRole.fromMap),
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceOnlyAuthEnabled: pulumi.decodeOptionalInput(
        map['deviceOnlyAuthEnabled'],
        pulumi.decodeBool,
      ),
      disabledByMicrosoft: pulumi.decodeOptionalInput(
        map['disabledByMicrosoft'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      fallbackPublicClientEnabled: pulumi.decodeOptionalInput(
        map['fallbackPublicClientEnabled'],
        pulumi.decodeBool,
      ),
      featureTags: pulumi.decodeOptionalInput(
        map['featureTags'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationFeatureTag.fromMap),
      ),
      groupMembershipClaims: pulumi.decodeOptionalInput(
        map['groupMembershipClaims'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identifierUris: pulumi.decodeOptionalInput(
        map['identifierUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logoImage: pulumi.decodeOptionalInput(
        map['logoImage'],
        pulumi.decodeString,
      ),
      logoUrl: pulumi.decodeOptionalInput(map['logoUrl'], pulumi.decodeString),
      marketingUrl: pulumi.decodeOptionalInput(
        map['marketingUrl'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      oauth2PermissionScopeIds: pulumi.decodeOptionalInput(
        map['oauth2PermissionScopeIds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      oauth2PostResponseRequired: pulumi.decodeOptionalInput(
        map['oauth2PostResponseRequired'],
        pulumi.decodeBool,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      optionalClaims: pulumi.decodeOptionalObjectInput(
        map['optionalClaims'],
        ApplicationOptionalClaims.fromMap,
      ),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        ApplicationPassword.fromMap,
      ),
      preventDuplicateNames: pulumi.decodeOptionalInput(
        map['preventDuplicateNames'],
        pulumi.decodeBool,
      ),
      privacyStatementUrl: pulumi.decodeOptionalInput(
        map['privacyStatementUrl'],
        pulumi.decodeString,
      ),
      publicClient: pulumi.decodeOptionalObjectInput(
        map['publicClient'],
        ApplicationPublicClient.fromMap,
      ),
      publisherDomain: pulumi.decodeOptionalInput(
        map['publisherDomain'],
        pulumi.decodeString,
      ),
      requiredResourceAccesses: pulumi.decodeOptionalInput(
        map['requiredResourceAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationRequiredResourceAccess.fromMap,
        ),
      ),
      serviceManagementReference: pulumi.decodeOptionalInput(
        map['serviceManagementReference'],
        pulumi.decodeString,
      ),
      signInAudience: pulumi.decodeOptionalInput(
        map['signInAudience'],
        pulumi.decodeString,
      ),
      singlePageApplication: pulumi.decodeOptionalObjectInput(
        map['singlePageApplication'],
        ApplicationSinglePageApplication.fromMap,
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      termsOfServiceUrl: pulumi.decodeOptionalInput(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
      web: pulumi.decodeOptionalObjectInput(map['web'], ApplicationWeb.fromMap),
    );
  }
}
