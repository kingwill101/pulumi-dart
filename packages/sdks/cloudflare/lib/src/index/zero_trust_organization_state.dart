// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_organization_custom_pages.dart';
import 'zero_trust_organization_login_design.dart';
import 'zero_trust_organization_mfa_config.dart';
import 'zero_trust_organization_mfa_piv_key_requirements.dart';
import 'zero_trust_organization_service_token_inactivity.dart';

/// Input properties used for looking up and filtering ZeroTrustOrganization resources.
class const ZeroTrustOrganizationState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// When set to true, users can authenticate via WARP for any application in your organization. Application settings will take precedence over this value.
  final pulumi.Input<bool?>? allowAuthenticateViaWarp,

  /// The unique subdomain assigned to your Zero Trust organization. If omitted on creation, a unique subdomain is auto-generated in the format `adjective-noun-hex4` (e.g. `frosty-moon-7a3b.cloudflareaccess.com`).
  final pulumi.Input<String?>? authDomain,

  /// When set to `true`, users skip the identity provider selection step during login.
  final pulumi.Input<bool?>? autoRedirectToIdentity,
  final pulumi.Input<ZeroTrustOrganizationCustomPages?>? customPages,

  /// Determines whether to deny all requests to Cloudflare-protected resources that lack an associated Access application. If enabled, you must explicitly configure an Access application and policy to allow traffic to your Cloudflare-protected resources. For domains you want to be public across all subdomains, add the domain to the `denyUnmatchedRequestsExemptedZoneNames` array.
  final pulumi.Input<bool?>? denyUnmatchedRequests,

  /// Contains zone names to exempt from the `denyUnmatchedRequests` feature. Requests to a subdomain in an exempted zone will block unauthenticated traffic by default if there is a configured Access application and policy that matches the request.
  final pulumi.Input<List<String>?>? denyUnmatchedRequestsExemptedZoneNames,

  /// Whether creation of end user applications is disabled for this organization.
  final pulumi.Input<bool?>? disableEndUserAppCreation,

  /// Lock all settings as Read-Only in the Dashboard, regardless of user permission. Updates may only be made via the API or Terraform for this account when enabled.
  final pulumi.Input<bool?>? isUiReadOnly,
  final pulumi.Input<ZeroTrustOrganizationLoginDesign?>? loginDesign,

  /// Configures multi-factor authentication (MFA) settings for an organization.
  final pulumi.Input<ZeroTrustOrganizationMfaConfig?>? mfaConfig,

  /// Indicates if this organization can enforce multi-factor authentication (MFA) requirements at the application and policy level.
  final pulumi.Input<bool?>? mfaConfigurationAllowed,

  /// Configures PIV key requirements for MFA using hardware security keys.
  final pulumi.Input<ZeroTrustOrganizationMfaPivKeyRequirements?>?
  mfaPivKeyRequirements,

  /// Determines whether global MFA settings apply to applications by default. The organization must have MFA enabled with at least one authentication method and a session duration configured. Note: 'allowed*authenticators' cannot contain only the infrastructure SSH authenticators ('piv*key' and 'ssh*fido2*key') if the organization has any non-infrastructure applications.
  final pulumi.Input<bool?>? mfaRequiredForAllApps,

  /// The name of your Zero Trust organization. When omitted on creation, defaults to the provided auth_domain; when both are omitted, defaults to the auto-generated subdomain slug (e.g. frosty-moon-7a3b).
  final pulumi.Input<String?>? name,

  /// Configures automatic enforcement for inactive service tokens. A service token is inactive if no policy references it, and it has not successfully authenticated with an Access application during the selected inactivity period. This setting applies to every service token in your Zero Trust account.
  final pulumi.Input<ZeroTrustOrganizationServiceTokenInactivity?>?
  serviceTokenInactivity,

  /// The amount of time that tokens issued for applications will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  final pulumi.Input<String?>? sessionDuration,

  /// Enables new behaviors for requests made with Access service tokens. Unauthorized requests emit audit logs, and return a 401 or 403 status code in the response instead of redirecting to the login page. Successful requests no longer receive a CF_Authorization cookie in the response. Zero Trust organizations created on or after October 5, 2026 will have this setting enabled by default, and cannot disable it.
  final pulumi.Input<bool?>? strictServiceTokenAuth,

  /// The account tags of organizations trusted by this organization for policy and device posture sharing.
  final pulumi.Input<List<String>?>? trustedAccounts,

  /// A description of the reason why the UI read only field is being toggled.
  final pulumi.Input<String?>? uiReadOnlyToggleReason,

  /// The amount of time a user seat is inactive before it expires. When the user seat exceeds the set time of inactivity, the user is removed as an active seat and no longer counts against your Teams seat count.  Minimum value for this setting is 1 month (730h). Must be in the format `300ms` or `2h45m`. Valid time units are: `ns`, `us` (or `µs`), `ms`, `s`, `m`, `h`.
  final pulumi.Input<String?>? userSeatExpirationInactiveTime,

  /// When enabled, unsuccessful WARP authentication requests with a non-HTML Accept header return a 401 response instead of redirecting to the login page.
  final pulumi.Input<bool?>? warpAuthNonBrowser401,

  /// The amount of time that tokens issued for applications will be valid. Must be in the format `30m` or `2h45m`. Valid time units are: m, h.
  final pulumi.Input<String?>? warpAuthSessionDuration,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowAuthenticateViaWarp': ?allowAuthenticateViaWarp,
      'authDomain': ?authDomain,
      'autoRedirectToIdentity': ?autoRedirectToIdentity,
      'customPages':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustOrganizationCustomPages,
            Map<String, dynamic>
          >(customPages, (value) => value.toMap()),
      'denyUnmatchedRequests': ?denyUnmatchedRequests,
      'denyUnmatchedRequestsExemptedZoneNames':
          ?denyUnmatchedRequestsExemptedZoneNames,
      'disableEndUserAppCreation': ?disableEndUserAppCreation,
      'isUiReadOnly': ?isUiReadOnly,
      'loginDesign':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustOrganizationLoginDesign,
            Map<String, dynamic>
          >(loginDesign, (value) => value.toMap()),
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustOrganizationMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'mfaConfigurationAllowed': ?mfaConfigurationAllowed,
      'mfaPivKeyRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustOrganizationMfaPivKeyRequirements,
            Map<String, dynamic>
          >(mfaPivKeyRequirements, (value) => value.toMap()),
      'mfaRequiredForAllApps': ?mfaRequiredForAllApps,
      'name': ?name,
      'serviceTokenInactivity':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustOrganizationServiceTokenInactivity,
            Map<String, dynamic>
          >(serviceTokenInactivity, (value) => value.toMap()),
      'sessionDuration': ?sessionDuration,
      'strictServiceTokenAuth': ?strictServiceTokenAuth,
      'trustedAccounts': ?trustedAccounts,
      'uiReadOnlyToggleReason': ?uiReadOnlyToggleReason,
      'userSeatExpirationInactiveTime': ?userSeatExpirationInactiveTime,
      'warpAuthNonBrowser401': ?warpAuthNonBrowser401,
      'warpAuthSessionDuration': ?warpAuthSessionDuration,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowAuthenticateViaWarp: pulumi.decodeOptionalInput(
        map['allowAuthenticateViaWarp'],
        pulumi.decodeBool,
      ),
      authDomain: pulumi.decodeOptionalInput(
        map['authDomain'],
        pulumi.decodeString,
      ),
      autoRedirectToIdentity: pulumi.decodeOptionalInput(
        map['autoRedirectToIdentity'],
        pulumi.decodeBool,
      ),
      customPages: pulumi.decodeOptionalObjectInput(
        map['customPages'],
        ZeroTrustOrganizationCustomPages.fromMap,
      ),
      denyUnmatchedRequests: pulumi.decodeOptionalInput(
        map['denyUnmatchedRequests'],
        pulumi.decodeBool,
      ),
      denyUnmatchedRequestsExemptedZoneNames: pulumi.decodeOptionalInput(
        map['denyUnmatchedRequestsExemptedZoneNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disableEndUserAppCreation: pulumi.decodeOptionalInput(
        map['disableEndUserAppCreation'],
        pulumi.decodeBool,
      ),
      isUiReadOnly: pulumi.decodeOptionalInput(
        map['isUiReadOnly'],
        pulumi.decodeBool,
      ),
      loginDesign: pulumi.decodeOptionalObjectInput(
        map['loginDesign'],
        ZeroTrustOrganizationLoginDesign.fromMap,
      ),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        ZeroTrustOrganizationMfaConfig.fromMap,
      ),
      mfaConfigurationAllowed: pulumi.decodeOptionalInput(
        map['mfaConfigurationAllowed'],
        pulumi.decodeBool,
      ),
      mfaPivKeyRequirements: pulumi.decodeOptionalObjectInput(
        map['mfaPivKeyRequirements'],
        ZeroTrustOrganizationMfaPivKeyRequirements.fromMap,
      ),
      mfaRequiredForAllApps: pulumi.decodeOptionalInput(
        map['mfaRequiredForAllApps'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceTokenInactivity: pulumi.decodeOptionalObjectInput(
        map['serviceTokenInactivity'],
        ZeroTrustOrganizationServiceTokenInactivity.fromMap,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      strictServiceTokenAuth: pulumi.decodeOptionalInput(
        map['strictServiceTokenAuth'],
        pulumi.decodeBool,
      ),
      trustedAccounts: pulumi.decodeOptionalInput(
        map['trustedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uiReadOnlyToggleReason: pulumi.decodeOptionalInput(
        map['uiReadOnlyToggleReason'],
        pulumi.decodeString,
      ),
      userSeatExpirationInactiveTime: pulumi.decodeOptionalInput(
        map['userSeatExpirationInactiveTime'],
        pulumi.decodeString,
      ),
      warpAuthNonBrowser401: pulumi.decodeOptionalInput(
        map['warpAuthNonBrowser401'],
        pulumi.decodeBool,
      ),
      warpAuthSessionDuration: pulumi.decodeOptionalInput(
        map['warpAuthSessionDuration'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
