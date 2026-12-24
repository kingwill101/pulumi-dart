// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationRegistration resources.
class const ApplicationRegistrationState({
  /// The Client ID for the application, which is globally unique.
  final pulumi.Input<String?>? clientId,

  /// A description of the application, as shown to end users.
  final pulumi.Input<String?>? description,

  /// Whether Microsoft has disabled the registered application. If the application is disabled, this will be a string indicating the status/reason, e.g. `DisabledDueToViolationOfServicesAgreement`
  final pulumi.Input<String?>? disabledByMicrosoft,

  /// The display name for the application.
  final pulumi.Input<String?>? displayName,

  /// Configures the `groups` claim issued in a user or OAuth access token that the app expects. Possible values are `None`, `SecurityGroup`, `DirectoryRole`, `ApplicationGroup` or `All`.
  final pulumi.Input<List<String>?>? groupMembershipClaims,

  /// Home page or landing page of the application.
  final pulumi.Input<String?>? homepageUrl,

  /// Whether this web application can request an access token using OAuth implicit flow.
  final pulumi.Input<bool?>? implicitAccessTokenIssuanceEnabled,

  /// Whether this web application can request an ID token using OAuth implicit flow.
  final pulumi.Input<bool?>? implicitIdTokenIssuanceEnabled,

  /// The URL that will be used by Microsoft's authorization service to sign out a user using front-channel, back-channel or SAML logout protocols.
  final pulumi.Input<String?>? logoutUrl,

  /// URL of the marketing page for the application.
  final pulumi.Input<String?>? marketingUrl,

  /// User-specified notes relevant for the management of the application.
  final pulumi.Input<String?>? notes,

  /// The object ID of the application within the tenant.
  final pulumi.Input<String?>? objectId,

  /// URL of the privacy statement for the application.
  final pulumi.Input<String?>? privacyStatementUrl,

  /// The verified publisher domain for the application.
  final pulumi.Input<String?>? publisherDomain,

  /// The access token version expected by this resource. Must be one of `1` or `2`, and must be `2` when `signInAudience` is either `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount` Defaults to `2`.
  final pulumi.Input<int?>? requestedAccessTokenVersion,

  /// References application context information from a Service or Asset Management database.
  final pulumi.Input<String?>? serviceManagementReference,

  /// The Microsoft account types that are supported for the current application. Must be one of `AzureADMyOrg`, `AzureADMultipleOrgs`, `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount`. Defaults to `AzureADMyOrg`.
  final pulumi.Input<String?>? signInAudience,

  /// URL of the support page for the application.
  final pulumi.Input<String?>? supportUrl,

  /// URL of the terms of service statement for the application.
  final pulumi.Input<String?>? termsOfServiceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'description': ?description,
      'disabledByMicrosoft': ?disabledByMicrosoft,
      'displayName': ?displayName,
      'groupMembershipClaims': ?groupMembershipClaims,
      'homepageUrl': ?homepageUrl,
      'implicitAccessTokenIssuanceEnabled': ?implicitAccessTokenIssuanceEnabled,
      'implicitIdTokenIssuanceEnabled': ?implicitIdTokenIssuanceEnabled,
      'logoutUrl': ?logoutUrl,
      'marketingUrl': ?marketingUrl,
      'notes': ?notes,
      'objectId': ?objectId,
      'privacyStatementUrl': ?privacyStatementUrl,
      'publisherDomain': ?publisherDomain,
      'requestedAccessTokenVersion': ?requestedAccessTokenVersion,
      'serviceManagementReference': ?serviceManagementReference,
      'signInAudience': ?signInAudience,
      'supportUrl': ?supportUrl,
      'termsOfServiceUrl': ?termsOfServiceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabledByMicrosoft: pulumi.decodeOptionalInput(
        map['disabledByMicrosoft'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupMembershipClaims: pulumi.decodeOptionalInput(
        map['groupMembershipClaims'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      homepageUrl: pulumi.decodeOptionalInput(
        map['homepageUrl'],
        pulumi.decodeString,
      ),
      implicitAccessTokenIssuanceEnabled: pulumi.decodeOptionalInput(
        map['implicitAccessTokenIssuanceEnabled'],
        pulumi.decodeBool,
      ),
      implicitIdTokenIssuanceEnabled: pulumi.decodeOptionalInput(
        map['implicitIdTokenIssuanceEnabled'],
        pulumi.decodeBool,
      ),
      logoutUrl: pulumi.decodeOptionalInput(
        map['logoutUrl'],
        pulumi.decodeString,
      ),
      marketingUrl: pulumi.decodeOptionalInput(
        map['marketingUrl'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      privacyStatementUrl: pulumi.decodeOptionalInput(
        map['privacyStatementUrl'],
        pulumi.decodeString,
      ),
      publisherDomain: pulumi.decodeOptionalInput(
        map['publisherDomain'],
        pulumi.decodeString,
      ),
      requestedAccessTokenVersion: pulumi.decodeOptionalInput(
        map['requestedAccessTokenVersion'],
        pulumi.decodeInt,
      ),
      serviceManagementReference: pulumi.decodeOptionalInput(
        map['serviceManagementReference'],
        pulumi.decodeString,
      ),
      signInAudience: pulumi.decodeOptionalInput(
        map['signInAudience'],
        pulumi.decodeString,
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      termsOfServiceUrl: pulumi.decodeOptionalInput(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
