// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_cors_headers.dart';
import 'get_zero_trust_access_application_destination.dart';
import 'get_zero_trust_access_application_filter.dart';
import 'get_zero_trust_access_application_footer_link.dart';
import 'get_zero_trust_access_application_landing_page_design.dart';
import 'get_zero_trust_access_application_mfa_config.dart';
import 'get_zero_trust_access_application_policy.dart';
import 'get_zero_trust_access_application_saas_app.dart';
import 'get_zero_trust_access_application_scim_config.dart';
import 'get_zero_trust_access_application_target_criteria.dart';

/// Result data returned by getZeroTrustAccessApplication.
class const GetZeroTrustAccessApplicationResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// When set to true, users can authenticate to this application using their WARP session.  When set to false this application will always require direct IdP authentication. This setting always overrides the organization setting for WARP authentication.
  final bool? allowAuthenticateViaWarp,

  /// Enables loading application content in an iFrame.
  final bool? allowIframe,

  /// The identity providers your users can select when connecting to this application. Defaults to all IdPs configured in your account.
  final List<String>? allowedIdps,

  /// Identifier.
  final String? appId,

  /// The image URL of the logo shown in the App Launcher header.
  final String? appLauncherLogoUrl,

  /// Displays the application in the App Launcher.
  final bool? appLauncherVisible,

  /// Audience tag.
  final String? aud,

  /// When set to `true`, users skip the identity provider selection step during login. You must specify only one identity provider in allowed_idps.
  final bool? autoRedirectToIdentity,

  /// The background color of the App Launcher page.
  final String? bgColor,
  final GetZeroTrustAccessApplicationCorsHeaders? corsHeaders,

  /// The custom error message shown to a user when they are denied access to the application.
  final String? customDenyMessage,

  /// The custom URL a user is redirected to when they are denied access to the application when failing identity-based rules.
  final String? customDenyUrl,

  /// The custom URL a user is redirected to when they are denied access to the application when failing non-identity rules.
  final String? customNonIdentityDenyUrl,

  /// The custom pages that will be displayed when applicable for this application
  final List<String>? customPages,

  /// List of destinations secured by Access. This supersedes `selfHostedDomains` to allow for more flexibility in defining different types of domains. If `destinations` are provided, then `selfHostedDomains` will be ignored.
  final List<GetZeroTrustAccessApplicationDestination>? destinations,

  /// The primary hostname and path secured by Access. This domain will be displayed if the app is visible in the App Launcher.
  final String? domain,

  /// Enables the binding cookie, which increases security against compromised authorization tokens and CSRF attacks.
  final bool? enableBindingCookie,
  final GetZeroTrustAccessApplicationFilter? filter,

  /// The links in the App Launcher footer.
  final List<GetZeroTrustAccessApplicationFooterLink>? footerLinks,

  /// The background color of the App Launcher header.
  final String? headerBgColor,

  /// Enables the HttpOnly cookie attribute, which increases security against XSS attacks.
  final bool? httpOnlyCookieAttribute,

  /// Identifier.
  final String? id,

  /// The design of the App Launcher landing page shown to users when they log in.
  final GetZeroTrustAccessApplicationLandingPageDesign? landingPageDesign,

  /// The image URL for the logo shown in the App Launcher dashboard.
  final String? logoUrl,

  /// Configures multi-factor authentication (MFA) settings for the application. Only valid for self*hosted, ssh, vnc, rdp, and infrastructure application types. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  final GetZeroTrustAccessApplicationMfaConfig? mfaConfig,

  /// The name of the application.
  final String? name,

  /// Allows options preflight requests to bypass Access authentication and go directly to the origin. Cannot turn on if corsHeaders is set.
  final bool? optionsPreflightBypass,

  /// Enables cookie paths to scope an application's JWT to the application path. If disabled, the JWT will scope to the hostname by default
  final bool? pathCookieAttribute,
  final List<GetZeroTrustAccessApplicationPolicy>? policies,

  /// Allows matching Access Service Tokens passed HTTP in a single header with this name.
  /// This works as an alternative to the (CF-Access-Client-Id, CF-Access-Client-Secret) pair of headers.
  /// The header value will be interpreted as a json object similar to:
  /// {
  /// "cf-access-client-id": "88bf3b6d86161464f6509f7219099e57.access.example.com",
  /// "cf-access-client-secret": "bdd31cbc4dec990953e39163fbbb194c93313ca9f0a6e420346af9d326b1d2a5"
  /// }
  final String? readServiceTokensFromHeader,
  final GetZeroTrustAccessApplicationSaasApp? saasApp,

  /// Sets the SameSite cookie setting, which provides increased security against CSRF attacks.
  final String? sameSiteCookieAttribute,

  /// Configuration for provisioning to this application via SCIM. This is currently in closed beta.
  final GetZeroTrustAccessApplicationScimConfig? scimConfig,

  /// List of public domains that Access will secure. This field is deprecated in favor of `destinations` and will be supported until **November 21, 2025.** If `destinations` are provided, then `selfHostedDomains` will be ignored.
  final List<String>? selfHostedDomains,

  /// Returns a 401 status code when the request is blocked by a Service Auth policy.
  final bool? serviceAuth401Redirect,

  /// The amount of time that tokens issued for this application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h. For infrastructure applications, this is the maximum connection duration; connections are terminated once it elapses. Infrastructure durations must use s, m, or h and resolve to whole seconds. Defaults to `24h` for supported application types.
  final String? sessionDuration,

  /// Determines when to skip the App Launcher landing page.
  final bool? skipAppLauncherLoginPage,

  /// Enables automatic authentication through cloudflared.
  final bool? skipInterstitial,

  /// The tags you want assigned to an application. Tags are used to filter applications in the App Launcher dashboard.
  final List<String>? tags,
  final List<GetZeroTrustAccessApplicationTargetCriteria>? targetCriterias,

  /// The application type.
  /// Available values: "self*hosted", "saas", "ssh", "vnc", "app*launcher", "warp", "biso", "bookmark", "dash*sso", "infrastructure", "rdp", "mcp", "mcp*portal".
  final String? type,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowAuthenticateViaWarp': ?allowAuthenticateViaWarp,
      'allowIframe': ?allowIframe,
      'allowedIdps': ?allowedIdps,
      'appId': ?appId,
      'appLauncherLogoUrl': ?appLauncherLogoUrl,
      'appLauncherVisible': ?appLauncherVisible,
      'aud': ?aud,
      'autoRedirectToIdentity': ?autoRedirectToIdentity,
      'bgColor': ?bgColor,
      'corsHeaders': ?corsHeaders?.toMap(),
      'customDenyMessage': ?customDenyMessage,
      'customDenyUrl': ?customDenyUrl,
      'customNonIdentityDenyUrl': ?customNonIdentityDenyUrl,
      'customPages': ?customPages,
      'destinations': ?switch (destinations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessApplicationDestination,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'domain': ?domain,
      'enableBindingCookie': ?enableBindingCookie,
      'filter': ?filter?.toMap(),
      'footerLinks': ?switch (footerLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessApplicationFooterLink,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'headerBgColor': ?headerBgColor,
      'httpOnlyCookieAttribute': ?httpOnlyCookieAttribute,
      'id': ?id,
      'landingPageDesign': ?landingPageDesign?.toMap(),
      'logoUrl': ?logoUrl,
      'mfaConfig': ?mfaConfig?.toMap(),
      'name': ?name,
      'optionsPreflightBypass': ?optionsPreflightBypass,
      'pathCookieAttribute': ?pathCookieAttribute,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessApplicationPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'readServiceTokensFromHeader': ?readServiceTokensFromHeader,
      'saasApp': ?saasApp?.toMap(),
      'sameSiteCookieAttribute': ?sameSiteCookieAttribute,
      'scimConfig': ?scimConfig?.toMap(),
      'selfHostedDomains': ?selfHostedDomains,
      'serviceAuth401Redirect': ?serviceAuth401Redirect,
      'sessionDuration': ?sessionDuration,
      'skipAppLauncherLoginPage': ?skipAppLauncherLoginPage,
      'skipInterstitial': ?skipInterstitial,
      'tags': ?tags,
      'targetCriterias': ?switch (targetCriterias) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessApplicationTargetCriteria,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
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
      allowIframe: pulumi.decodeOptional(map['allowIframe'], pulumi.decodeBool),
      allowedIdps: pulumi.decodeOptional(
        map['allowedIdps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      appLauncherLogoUrl: pulumi.decodeOptional(
        map['appLauncherLogoUrl'],
        pulumi.decodeString,
      ),
      appLauncherVisible: pulumi.decodeOptional(
        map['appLauncherVisible'],
        pulumi.decodeBool,
      ),
      aud: pulumi.decodeOptional(map['aud'], pulumi.decodeString),
      autoRedirectToIdentity: pulumi.decodeOptional(
        map['autoRedirectToIdentity'],
        pulumi.decodeBool,
      ),
      bgColor: pulumi.decodeOptional(map['bgColor'], pulumi.decodeString),
      corsHeaders: pulumi.decodeNullableObject(
        map['corsHeaders'],
        GetZeroTrustAccessApplicationCorsHeaders.fromMap,
      ),
      customDenyMessage: pulumi.decodeOptional(
        map['customDenyMessage'],
        pulumi.decodeString,
      ),
      customDenyUrl: pulumi.decodeOptional(
        map['customDenyUrl'],
        pulumi.decodeString,
      ),
      customNonIdentityDenyUrl: pulumi.decodeOptional(
        map['customNonIdentityDenyUrl'],
        pulumi.decodeString,
      ),
      customPages: pulumi.decodeOptional(
        map['customPages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptional(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationDestination.fromMap,
        ),
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      enableBindingCookie: pulumi.decodeOptional(
        map['enableBindingCookie'],
        pulumi.decodeBool,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessApplicationFilter.fromMap,
      ),
      footerLinks: pulumi.decodeOptional(
        map['footerLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationFooterLink.fromMap,
        ),
      ),
      headerBgColor: pulumi.decodeOptional(
        map['headerBgColor'],
        pulumi.decodeString,
      ),
      httpOnlyCookieAttribute: pulumi.decodeOptional(
        map['httpOnlyCookieAttribute'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      landingPageDesign: pulumi.decodeNullableObject(
        map['landingPageDesign'],
        GetZeroTrustAccessApplicationLandingPageDesign.fromMap,
      ),
      logoUrl: pulumi.decodeOptional(map['logoUrl'], pulumi.decodeString),
      mfaConfig: pulumi.decodeNullableObject(
        map['mfaConfig'],
        GetZeroTrustAccessApplicationMfaConfig.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optionsPreflightBypass: pulumi.decodeOptional(
        map['optionsPreflightBypass'],
        pulumi.decodeBool,
      ),
      pathCookieAttribute: pulumi.decodeOptional(
        map['pathCookieAttribute'],
        pulumi.decodeBool,
      ),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationPolicy.fromMap,
        ),
      ),
      readServiceTokensFromHeader: pulumi.decodeOptional(
        map['readServiceTokensFromHeader'],
        pulumi.decodeString,
      ),
      saasApp: pulumi.decodeNullableObject(
        map['saasApp'],
        GetZeroTrustAccessApplicationSaasApp.fromMap,
      ),
      sameSiteCookieAttribute: pulumi.decodeOptional(
        map['sameSiteCookieAttribute'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeNullableObject(
        map['scimConfig'],
        GetZeroTrustAccessApplicationScimConfig.fromMap,
      ),
      selfHostedDomains: pulumi.decodeOptional(
        map['selfHostedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAuth401Redirect: pulumi.decodeOptional(
        map['serviceAuth401Redirect'],
        pulumi.decodeBool,
      ),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      skipAppLauncherLoginPage: pulumi.decodeOptional(
        map['skipAppLauncherLoginPage'],
        pulumi.decodeBool,
      ),
      skipInterstitial: pulumi.decodeOptional(
        map['skipInterstitial'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetCriterias: pulumi.decodeOptional(
        map['targetCriterias'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationTargetCriteria.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
