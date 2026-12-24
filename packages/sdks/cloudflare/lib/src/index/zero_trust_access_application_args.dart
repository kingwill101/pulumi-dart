// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_cors_headers.dart';
import 'zero_trust_access_application_destination.dart';
import 'zero_trust_access_application_footer_link.dart';
import 'zero_trust_access_application_landing_page_design.dart';
import 'zero_trust_access_application_mfa_config.dart';
import 'zero_trust_access_application_oauth_configuration.dart';
import 'zero_trust_access_application_policy.dart';
import 'zero_trust_access_application_saas_app.dart';
import 'zero_trust_access_application_scim_config.dart';
import 'zero_trust_access_application_target_criteria.dart';

/// {@template pulumi_index_zero_trust_access_application_zero_trust_access_application_args_doc}
/// The set of arguments for ZeroTrustAccessApplication.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_application_zero_trust_access_application_args_doc}
class const ZeroTrustAccessApplicationArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// When set to true, users can authenticate to this application using their WARP session.  When set to false this application will always require direct IdP authentication. This setting always overrides the organization setting for WARP authentication.
  final pulumi.Input<bool?>? allowAuthenticateViaWarp,

  /// Enables loading application content in an iFrame.
  final pulumi.Input<bool?>? allowIframe,

  /// The identity providers your users can select when connecting to this application. Defaults to all IdPs configured in your account.
  final pulumi.Input<List<String>?>? allowedIdps,

  /// The image URL of the logo shown in the App Launcher header.
  final pulumi.Input<String?>? appLauncherLogoUrl,

  /// Displays the application in the App Launcher.
  final pulumi.Input<bool?>? appLauncherVisible,

  /// When set to `true`, users skip the identity provider selection step during login. You must specify only one identity provider in allowed_idps.
  final pulumi.Input<bool?>? autoRedirectToIdentity,

  /// The background color of the App Launcher page.
  final pulumi.Input<String?>? bgColor,
  final pulumi.Input<ZeroTrustAccessApplicationCorsHeaders?>? corsHeaders,

  /// The custom error message shown to a user when they are denied access to the application.
  final pulumi.Input<String?>? customDenyMessage,

  /// The custom URL a user is redirected to when they are denied access to the application when failing identity-based rules.
  final pulumi.Input<String?>? customDenyUrl,

  /// The custom URL a user is redirected to when they are denied access to the application when failing non-identity rules.
  final pulumi.Input<String?>? customNonIdentityDenyUrl,

  /// The custom pages that will be displayed when applicable for this application
  final pulumi.Input<List<String>?>? customPages,

  /// List of destinations secured by Access. This supersedes `selfHostedDomains` to allow for more flexibility in defining different types of domains. If `destinations` are provided, then `selfHostedDomains` will be ignored.
  final pulumi.Input<List<ZeroTrustAccessApplicationDestination>?>?
  destinations,

  /// The primary hostname and path secured by Access. This domain will be displayed if the app is visible in the App Launcher.
  final pulumi.Input<String?>? domain,

  /// Enables the binding cookie, which increases security against compromised authorization tokens and CSRF attacks.
  final pulumi.Input<bool?>? enableBindingCookie,

  /// The links in the App Launcher footer.
  final pulumi.Input<List<ZeroTrustAccessApplicationFooterLink>?>? footerLinks,

  /// The background color of the App Launcher header.
  final pulumi.Input<String?>? headerBgColor,

  /// Enables the HttpOnly cookie attribute, which increases security against XSS attacks.
  final pulumi.Input<bool?>? httpOnlyCookieAttribute,

  /// The design of the App Launcher landing page shown to users when they log in.
  final pulumi.Input<ZeroTrustAccessApplicationLandingPageDesign?>?
  landingPageDesign,

  /// The image URL for the logo shown in the App Launcher dashboard.
  final pulumi.Input<String?>? logoUrl,

  /// Configures multi-factor authentication (MFA) settings for the application. Only valid for self*hosted, ssh, vnc, rdp, and infrastructure application types. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  final pulumi.Input<ZeroTrustAccessApplicationMfaConfig?>? mfaConfig,

  /// The name of the application.
  final pulumi.Input<String?>? name,

  /// Optional configuration for managing an OAuth authorization flow controlled by Access. When set, Access will act as the OAuth authorization server for this application. This feature is currently in beta.
  final pulumi.Input<ZeroTrustAccessApplicationOauthConfiguration?>?
  oauthConfiguration,

  /// Allows options preflight requests to bypass Access authentication and go directly to the origin. Cannot turn on if corsHeaders is set.
  final pulumi.Input<bool?>? optionsPreflightBypass,

  /// Enables cookie paths to scope an application's JWT to the application path. If disabled, the JWT will scope to the hostname by default
  final pulumi.Input<bool?>? pathCookieAttribute,

  /// The policies that Access applies to the application, in ascending order of precedence. Items can reference existing policies or create new policies exclusive to the application.
  final pulumi.Input<List<ZeroTrustAccessApplicationPolicy>?>? policies,

  /// Allows matching Access Service Tokens passed HTTP in a single header with this name.
  /// This works as an alternative to the (CF-Access-Client-Id, CF-Access-Client-Secret) pair of headers.
  /// The header value will be interpreted as a json object similar to:
  /// {
  /// "cf-access-client-id": "88bf3b6d86161464f6509f7219099e57.access.example.com",
  /// "cf-access-client-secret": "bdd31cbc4dec990953e39163fbbb194c93313ca9f0a6e420346af9d326b1d2a5"
  /// }
  final pulumi.Input<String?>? readServiceTokensFromHeader,
  final pulumi.Input<ZeroTrustAccessApplicationSaasApp?>? saasApp,

  /// Sets the SameSite cookie setting, which provides increased security against CSRF attacks.
  final pulumi.Input<String?>? sameSiteCookieAttribute,

  /// Configuration for provisioning to this application via SCIM. This is currently in closed beta.
  final pulumi.Input<ZeroTrustAccessApplicationScimConfig?>? scimConfig,

  /// List of public domains that Access will secure. This field is deprecated in favor of `destinations` and will be supported until **November 21, 2025.** If `destinations` are provided, then `selfHostedDomains` will be ignored.
  final pulumi.Input<List<String>?>? selfHostedDomains,

  /// Returns a 401 status code when the request is blocked by a Service Auth policy.
  final pulumi.Input<bool?>? serviceAuth401Redirect,

  /// The amount of time that tokens issued for this application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h. For infrastructure applications, this is the maximum connection duration; connections are terminated once it elapses. Infrastructure durations must use s, m, or h and resolve to whole seconds. Defaults to `24h` for supported application types.
  final pulumi.Input<String?>? sessionDuration,

  /// Determines when to skip the App Launcher landing page.
  final pulumi.Input<bool?>? skipAppLauncherLoginPage,

  /// Enables automatic authentication through cloudflared.
  final pulumi.Input<bool?>? skipInterstitial,

  /// The tags you want assigned to an application. Tags are used to filter applications in the App Launcher dashboard.
  final pulumi.Input<List<String>?>? tags,

  /// Defines targets covered by the application. Use either the legacy top-level target*attributes format or the rule format, but not both. The rule format requires include; require and exclude are optional. Each rule must contain a non-empty target*attributes or tags selector. Hostname selectors accept 1-5000 non-empty strings. Tag maps accept 1-50 non-empty keys, each with 1-50 non-empty values.
  final pulumi.Input<List<ZeroTrustAccessApplicationTargetCriteria>?>?
  targetCriterias,

  /// The application type.
  /// Available values: "self*hosted", "saas", "ssh", "vnc", "app*launcher", "warp", "biso", "bookmark", "dash*sso", "infrastructure", "rdp", "mcp", "mcp*portal", "proxyEndpoint".
  final pulumi.Input<String?>? type,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowAuthenticateViaWarp': ?allowAuthenticateViaWarp,
      'allowIframe': ?allowIframe,
      'allowedIdps': ?allowedIdps,
      'appLauncherLogoUrl': ?appLauncherLogoUrl,
      'appLauncherVisible': ?appLauncherVisible,
      'autoRedirectToIdentity': ?autoRedirectToIdentity,
      'bgColor': ?bgColor,
      'corsHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationCorsHeaders,
            Map<String, dynamic>
          >(corsHeaders, (value) => value.toMap()),
      'customDenyMessage': ?customDenyMessage,
      'customDenyUrl': ?customDenyUrl,
      'customNonIdentityDenyUrl': ?customNonIdentityDenyUrl,
      'customPages': ?customPages,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domain': ?domain,
      'enableBindingCookie': ?enableBindingCookie,
      'footerLinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationFooterLink>,
            List<Map<String, dynamic>>
          >(
            footerLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationFooterLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headerBgColor': ?headerBgColor,
      'httpOnlyCookieAttribute': ?httpOnlyCookieAttribute,
      'landingPageDesign':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationLandingPageDesign,
            Map<String, dynamic>
          >(landingPageDesign, (value) => value.toMap()),
      'logoUrl': ?logoUrl,
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': ?name,
      'oauthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationOauthConfiguration,
            Map<String, dynamic>
          >(oauthConfiguration, (value) => value.toMap()),
      'optionsPreflightBypass': ?optionsPreflightBypass,
      'pathCookieAttribute': ?pathCookieAttribute,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readServiceTokensFromHeader': ?readServiceTokensFromHeader,
      'saasApp':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationSaasApp,
            Map<String, dynamic>
          >(saasApp, (value) => value.toMap()),
      'sameSiteCookieAttribute': ?sameSiteCookieAttribute,
      'scimConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationScimConfig,
            Map<String, dynamic>
          >(scimConfig, (value) => value.toMap()),
      'selfHostedDomains': ?selfHostedDomains,
      'serviceAuth401Redirect': ?serviceAuth401Redirect,
      'sessionDuration': ?sessionDuration,
      'skipAppLauncherLoginPage': ?skipAppLauncherLoginPage,
      'skipInterstitial': ?skipInterstitial,
      'tags': ?tags,
      'targetCriterias':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationTargetCriteria>,
            List<Map<String, dynamic>>
          >(
            targetCriterias,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationTargetCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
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
      allowIframe: pulumi.decodeOptionalInput(
        map['allowIframe'],
        pulumi.decodeBool,
      ),
      allowedIdps: pulumi.decodeOptionalInput(
        map['allowedIdps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appLauncherLogoUrl: pulumi.decodeOptionalInput(
        map['appLauncherLogoUrl'],
        pulumi.decodeString,
      ),
      appLauncherVisible: pulumi.decodeOptionalInput(
        map['appLauncherVisible'],
        pulumi.decodeBool,
      ),
      autoRedirectToIdentity: pulumi.decodeOptionalInput(
        map['autoRedirectToIdentity'],
        pulumi.decodeBool,
      ),
      bgColor: pulumi.decodeOptionalInput(map['bgColor'], pulumi.decodeString),
      corsHeaders: pulumi.decodeOptionalObjectInput(
        map['corsHeaders'],
        ZeroTrustAccessApplicationCorsHeaders.fromMap,
      ),
      customDenyMessage: pulumi.decodeOptionalInput(
        map['customDenyMessage'],
        pulumi.decodeString,
      ),
      customDenyUrl: pulumi.decodeOptionalInput(
        map['customDenyUrl'],
        pulumi.decodeString,
      ),
      customNonIdentityDenyUrl: pulumi.decodeOptionalInput(
        map['customNonIdentityDenyUrl'],
        pulumi.decodeString,
      ),
      customPages: pulumi.decodeOptionalInput(
        map['customPages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationDestination.fromMap,
        ),
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enableBindingCookie: pulumi.decodeOptionalInput(
        map['enableBindingCookie'],
        pulumi.decodeBool,
      ),
      footerLinks: pulumi.decodeOptionalInput(
        map['footerLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationFooterLink.fromMap,
        ),
      ),
      headerBgColor: pulumi.decodeOptionalInput(
        map['headerBgColor'],
        pulumi.decodeString,
      ),
      httpOnlyCookieAttribute: pulumi.decodeOptionalInput(
        map['httpOnlyCookieAttribute'],
        pulumi.decodeBool,
      ),
      landingPageDesign: pulumi.decodeOptionalObjectInput(
        map['landingPageDesign'],
        ZeroTrustAccessApplicationLandingPageDesign.fromMap,
      ),
      logoUrl: pulumi.decodeOptionalInput(map['logoUrl'], pulumi.decodeString),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        ZeroTrustAccessApplicationMfaConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauthConfiguration: pulumi.decodeOptionalObjectInput(
        map['oauthConfiguration'],
        ZeroTrustAccessApplicationOauthConfiguration.fromMap,
      ),
      optionsPreflightBypass: pulumi.decodeOptionalInput(
        map['optionsPreflightBypass'],
        pulumi.decodeBool,
      ),
      pathCookieAttribute: pulumi.decodeOptionalInput(
        map['pathCookieAttribute'],
        pulumi.decodeBool,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationPolicy.fromMap,
        ),
      ),
      readServiceTokensFromHeader: pulumi.decodeOptionalInput(
        map['readServiceTokensFromHeader'],
        pulumi.decodeString,
      ),
      saasApp: pulumi.decodeOptionalObjectInput(
        map['saasApp'],
        ZeroTrustAccessApplicationSaasApp.fromMap,
      ),
      sameSiteCookieAttribute: pulumi.decodeOptionalInput(
        map['sameSiteCookieAttribute'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeOptionalObjectInput(
        map['scimConfig'],
        ZeroTrustAccessApplicationScimConfig.fromMap,
      ),
      selfHostedDomains: pulumi.decodeOptionalInput(
        map['selfHostedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAuth401Redirect: pulumi.decodeOptionalInput(
        map['serviceAuth401Redirect'],
        pulumi.decodeBool,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      skipAppLauncherLoginPage: pulumi.decodeOptionalInput(
        map['skipAppLauncherLoginPage'],
        pulumi.decodeBool,
      ),
      skipInterstitial: pulumi.decodeOptionalInput(
        map['skipInterstitial'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetCriterias: pulumi.decodeOptionalInput(
        map['targetCriterias'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationTargetCriteria.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
