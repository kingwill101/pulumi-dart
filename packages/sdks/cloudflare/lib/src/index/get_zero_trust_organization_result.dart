// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_organization_custom_pages.dart';
import 'get_zero_trust_organization_login_design.dart';
import 'get_zero_trust_organization_mfa_config.dart';
import 'get_zero_trust_organization_mfa_piv_key_requirements.dart';
import 'get_zero_trust_organization_service_token_inactivity.dart';

/// Result data returned by getZeroTrustOrganization.
class const GetZeroTrustOrganizationResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// When set to true, users can authenticate via WARP for any application in your organization. Application settings will take precedence over this value.
  final bool? allowAuthenticateViaWarp,

  /// The unique subdomain assigned to your Zero Trust organization. If omitted on creation, a unique subdomain is auto-generated in the format `adjective-noun-hex4` (e.g. `frosty-moon-7a3b.cloudflareaccess.com`).
  final String? authDomain,

  /// When set to `true`, users skip the identity provider selection step during login.
  final bool? autoRedirectToIdentity,
  final GetZeroTrustOrganizationCustomPages? customPages,

  /// Determines whether to deny all requests to Cloudflare-protected resources that lack an associated Access application. If enabled, you must explicitly configure an Access application and policy to allow traffic to your Cloudflare-protected resources. For domains you want to be public across all subdomains, add the domain to the `denyUnmatchedRequestsExemptedZoneNames` array.
  final bool? denyUnmatchedRequests,

  /// Contains zone names to exempt from the `denyUnmatchedRequests` feature. Requests to a subdomain in an exempted zone will block unauthenticated traffic by default if there is a configured Access application and policy that matches the request.
  final List<String>? denyUnmatchedRequestsExemptedZoneNames,

  /// Whether creation of end user applications is disabled for this organization.
  final bool? disableEndUserAppCreation,

  /// Lock all settings as Read-Only in the Dashboard, regardless of user permission. Updates may only be made via the API or Terraform for this account when enabled.
  final bool? isUiReadOnly,
  final GetZeroTrustOrganizationLoginDesign? loginDesign,

  /// Configures multi-factor authentication (MFA) settings for an organization.
  final GetZeroTrustOrganizationMfaConfig? mfaConfig,

  /// Configures PIV key requirements for MFA using hardware security keys.
  final GetZeroTrustOrganizationMfaPivKeyRequirements? mfaPivKeyRequirements,

  /// Determines whether global MFA settings apply to applications by default. The organization must have MFA enabled with at least one authentication method and a session duration configured. Note: 'allowed*authenticators' cannot contain only the infrastructure SSH authenticators ('piv*key' and 'ssh*fido2*key') if the organization has any non-infrastructure applications.
  final bool? mfaRequiredForAllApps,

  /// The name of your Zero Trust organization. When omitted on creation, defaults to the provided auth_domain; when both are omitted, defaults to the auto-generated subdomain slug (e.g. frosty-moon-7a3b).
  final String? name,

  /// Configures automatic enforcement for inactive service tokens. A service token is inactive if no policy references it, and it has not successfully authenticated with an Access application during the selected inactivity period. This setting applies to every service token in your Zero Trust account.
  final GetZeroTrustOrganizationServiceTokenInactivity? serviceTokenInactivity,

  /// The amount of time that tokens issued for applications will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  final String? sessionDuration,

  /// Enables new behaviors for requests made with Access service tokens. Unauthorized requests emit audit logs, and return a 401 or 403 status code in the response instead of redirecting to the login page. Successful requests no longer receive a CF_Authorization cookie in the response. Zero Trust organizations created on or after October 5, 2026 will have this setting enabled by default, and cannot disable it.
  final bool? strictServiceTokenAuth,

  /// The account tags of organizations trusted by this organization for policy and device posture sharing.
  final List<String>? trustedAccounts,

  /// A description of the reason why the UI read only field is being toggled.
  final String? uiReadOnlyToggleReason,

  /// The amount of time a user seat is inactive before it expires. When the user seat exceeds the set time of inactivity, the user is removed as an active seat and no longer counts against your Teams seat count.  Minimum value for this setting is 1 month (730h). Must be in the format `300ms` or `2h45m`. Valid time units are: `ns`, `us` (or `µs`), `ms`, `s`, `m`, `h`.
  final String? userSeatExpirationInactiveTime,

  /// When enabled, unsuccessful WARP authentication requests with a non-HTML Accept header return a 401 response instead of redirecting to the login page.
  final bool? warpAuthNonBrowser401,

  /// The amount of time that tokens issued for applications will be valid. Must be in the format `30m` or `2h45m`. Valid time units are: m, h.
  final String? warpAuthSessionDuration,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowAuthenticateViaWarp': ?allowAuthenticateViaWarp,
      'authDomain': ?authDomain,
      'autoRedirectToIdentity': ?autoRedirectToIdentity,
      'customPages': ?customPages?.toMap(),
      'denyUnmatchedRequests': ?denyUnmatchedRequests,
      'denyUnmatchedRequestsExemptedZoneNames':
          ?denyUnmatchedRequestsExemptedZoneNames,
      'disableEndUserAppCreation': ?disableEndUserAppCreation,
      'isUiReadOnly': ?isUiReadOnly,
      'loginDesign': ?loginDesign?.toMap(),
      'mfaConfig': ?mfaConfig?.toMap(),
      'mfaPivKeyRequirements': ?mfaPivKeyRequirements?.toMap(),
      'mfaRequiredForAllApps': ?mfaRequiredForAllApps,
      'name': ?name,
      'serviceTokenInactivity': ?serviceTokenInactivity?.toMap(),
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
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowAuthenticateViaWarp: pulumi.decodeOptional(
        map['allowAuthenticateViaWarp'],
        pulumi.decodeBool,
      ),
      authDomain: pulumi.decodeOptional(map['authDomain'], pulumi.decodeString),
      autoRedirectToIdentity: pulumi.decodeOptional(
        map['autoRedirectToIdentity'],
        pulumi.decodeBool,
      ),
      customPages: pulumi.decodeNullableObject(
        map['customPages'],
        GetZeroTrustOrganizationCustomPages.fromMap,
      ),
      denyUnmatchedRequests: pulumi.decodeOptional(
        map['denyUnmatchedRequests'],
        pulumi.decodeBool,
      ),
      denyUnmatchedRequestsExemptedZoneNames: pulumi.decodeOptional(
        map['denyUnmatchedRequestsExemptedZoneNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disableEndUserAppCreation: pulumi.decodeOptional(
        map['disableEndUserAppCreation'],
        pulumi.decodeBool,
      ),
      isUiReadOnly: pulumi.decodeOptional(
        map['isUiReadOnly'],
        pulumi.decodeBool,
      ),
      loginDesign: pulumi.decodeNullableObject(
        map['loginDesign'],
        GetZeroTrustOrganizationLoginDesign.fromMap,
      ),
      mfaConfig: pulumi.decodeNullableObject(
        map['mfaConfig'],
        GetZeroTrustOrganizationMfaConfig.fromMap,
      ),
      mfaPivKeyRequirements: pulumi.decodeNullableObject(
        map['mfaPivKeyRequirements'],
        GetZeroTrustOrganizationMfaPivKeyRequirements.fromMap,
      ),
      mfaRequiredForAllApps: pulumi.decodeOptional(
        map['mfaRequiredForAllApps'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceTokenInactivity: pulumi.decodeNullableObject(
        map['serviceTokenInactivity'],
        GetZeroTrustOrganizationServiceTokenInactivity.fromMap,
      ),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      strictServiceTokenAuth: pulumi.decodeOptional(
        map['strictServiceTokenAuth'],
        pulumi.decodeBool,
      ),
      trustedAccounts: pulumi.decodeOptional(
        map['trustedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uiReadOnlyToggleReason: pulumi.decodeOptional(
        map['uiReadOnlyToggleReason'],
        pulumi.decodeString,
      ),
      userSeatExpirationInactiveTime: pulumi.decodeOptional(
        map['userSeatExpirationInactiveTime'],
        pulumi.decodeString,
      ),
      warpAuthNonBrowser401: pulumi.decodeOptional(
        map['warpAuthNonBrowser401'],
        pulumi.decodeBool,
      ),
      warpAuthSessionDuration: pulumi.decodeOptional(
        map['warpAuthSessionDuration'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
