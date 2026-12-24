// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_cors_headers.dart';
import 'get_zero_trust_access_applications_result_destination.dart';
import 'get_zero_trust_access_applications_result_footer_link.dart';
import 'get_zero_trust_access_applications_result_landing_page_design.dart';
import 'get_zero_trust_access_applications_result_mfa_config.dart';
import 'get_zero_trust_access_applications_result_policy.dart';
import 'get_zero_trust_access_applications_result_saas_app.dart';
import 'get_zero_trust_access_applications_result_scim_config.dart';
import 'get_zero_trust_access_applications_result_target_criteria.dart';

class const GetZeroTrustAccessApplicationsResult({
  /// When set to true, users can authenticate to this application using their WARP session.  When set to false this application will always require direct IdP authentication. This setting always overrides the organization setting for WARP authentication.
  required final pulumi.Input<bool> allowAuthenticateViaWarp,

  /// Enables loading application content in an iFrame.
  required final pulumi.Input<bool> allowIframe,

  /// The identity providers your users can select when connecting to this application. Defaults to all IdPs configured in your account.
  required final pulumi.Input<List<String>> allowedIdps,

  /// The image URL of the logo shown in the App Launcher header.
  required final pulumi.Input<String> appLauncherLogoUrl,

  /// Displays the application in the App Launcher.
  required final pulumi.Input<bool> appLauncherVisible,

  /// Audience tag.
  required final pulumi.Input<String> aud,

  /// When set to `true`, users skip the identity provider selection step during login. You must specify only one identity provider in allowed_idps.
  required final pulumi.Input<bool> autoRedirectToIdentity,

  /// The background color of the App Launcher page.
  required final pulumi.Input<String> bgColor,
  required final pulumi.Input<GetZeroTrustAccessApplicationsResultCorsHeaders>
  corsHeaders,

  /// The custom error message shown to a user when they are denied access to the application.
  required final pulumi.Input<String> customDenyMessage,

  /// The custom URL a user is redirected to when they are denied access to the application when failing identity-based rules.
  required final pulumi.Input<String> customDenyUrl,

  /// The custom URL a user is redirected to when they are denied access to the application when failing non-identity rules.
  required final pulumi.Input<String> customNonIdentityDenyUrl,

  /// The custom pages that will be displayed when applicable for this application
  required final pulumi.Input<List<String>> customPages,

  /// List of destinations secured by Access. This supersedes `selfHostedDomains` to allow for more flexibility in defining different types of domains. If `destinations` are provided, then `selfHostedDomains` will be ignored.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultDestination>
  >
  destinations,

  /// The primary hostname and path secured by Access. This domain will be displayed if the app is visible in the App Launcher.
  required final pulumi.Input<String> domain,

  /// Enables the binding cookie, which increases security against compromised authorization tokens and CSRF attacks.
  required final pulumi.Input<bool> enableBindingCookie,

  /// The links in the App Launcher footer.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultFooterLink>
  >
  footerLinks,

  /// The background color of the App Launcher header.
  required final pulumi.Input<String> headerBgColor,

  /// Enables the HttpOnly cookie attribute, which increases security against XSS attacks.
  required final pulumi.Input<bool> httpOnlyCookieAttribute,

  /// UUID.
  required final pulumi.Input<String> id,

  /// The design of the App Launcher landing page shown to users when they log in.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultLandingPageDesign
  >
  landingPageDesign,

  /// The image URL for the logo shown in the App Launcher dashboard.
  required final pulumi.Input<String> logoUrl,

  /// Configures multi-factor authentication (MFA) settings for the application. Only valid for self*hosted, ssh, vnc, rdp, and infrastructure application types. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  required final pulumi.Input<GetZeroTrustAccessApplicationsResultMfaConfig>
  mfaConfig,

  /// The name of the application.
  required final pulumi.Input<String> name,

  /// Allows options preflight requests to bypass Access authentication and go directly to the origin. Cannot turn on if corsHeaders is set.
  required final pulumi.Input<bool> optionsPreflightBypass,

  /// Enables cookie paths to scope an application's JWT to the application path. If disabled, the JWT will scope to the hostname by default
  required final pulumi.Input<bool> pathCookieAttribute,
  required final pulumi.Input<List<GetZeroTrustAccessApplicationsResultPolicy>>
  policies,

  /// Allows matching Access Service Tokens passed HTTP in a single header with this name.
  /// This works as an alternative to the (CF-Access-Client-Id, CF-Access-Client-Secret) pair of headers.
  /// The header value will be interpreted as a json object similar to:
  /// {
  /// "cf-access-client-id": "88bf3b6d86161464f6509f7219099e57.access.example.com",
  /// "cf-access-client-secret": "bdd31cbc4dec990953e39163fbbb194c93313ca9f0a6e420346af9d326b1d2a5"
  /// }
  required final pulumi.Input<String> readServiceTokensFromHeader,
  required final pulumi.Input<GetZeroTrustAccessApplicationsResultSaasApp>
  saasApp,

  /// Sets the SameSite cookie setting, which provides increased security against CSRF attacks.
  required final pulumi.Input<String> sameSiteCookieAttribute,

  /// Configuration for provisioning to this application via SCIM. This is currently in closed beta.
  required final pulumi.Input<GetZeroTrustAccessApplicationsResultScimConfig>
  scimConfig,

  /// List of public domains that Access will secure. This field is deprecated in favor of `destinations` and will be supported until **November 21, 2025.** If `destinations` are provided, then `selfHostedDomains` will be ignored.
  required final pulumi.Input<List<String>> selfHostedDomains,

  /// Returns a 401 status code when the request is blocked by a Service Auth policy.
  required final pulumi.Input<bool> serviceAuth401Redirect,

  /// The amount of time that tokens issued for this application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h. For infrastructure applications, this is the maximum connection duration; connections are terminated once it elapses. Infrastructure durations must use s, m, or h and resolve to whole seconds. Defaults to `24h` for supported application types.
  required final pulumi.Input<String> sessionDuration,

  /// Determines when to skip the App Launcher landing page.
  required final pulumi.Input<bool> skipAppLauncherLoginPage,

  /// Enables automatic authentication through cloudflared.
  required final pulumi.Input<bool> skipInterstitial,

  /// The tags you want assigned to an application. Tags are used to filter applications in the App Launcher dashboard.
  required final pulumi.Input<List<String>> tags,
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultTargetCriteria>
  >
  targetCriterias,

  /// The application type.
  /// Available values: "self*hosted", "saas", "ssh", "vnc", "app*launcher", "warp", "biso", "bookmark", "dash*sso", "infrastructure", "rdp", "mcp", "mcp*portal".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAuthenticateViaWarp': allowAuthenticateViaWarp,
      'allowIframe': allowIframe,
      'allowedIdps': allowedIdps,
      'appLauncherLogoUrl': appLauncherLogoUrl,
      'appLauncherVisible': appLauncherVisible,
      'aud': aud,
      'autoRedirectToIdentity': autoRedirectToIdentity,
      'bgColor': bgColor,
      'corsHeaders':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultCorsHeaders,
            Map<String, dynamic>
          >(corsHeaders, (value) => value.toMap()),
      'customDenyMessage': customDenyMessage,
      'customDenyUrl': customDenyUrl,
      'customNonIdentityDenyUrl': customNonIdentityDenyUrl,
      'customPages': customPages,
      'destinations':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domain': domain,
      'enableBindingCookie': enableBindingCookie,
      'footerLinks':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultFooterLink>,
            List<Map<String, dynamic>>
          >(
            footerLinks,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultFooterLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headerBgColor': headerBgColor,
      'httpOnlyCookieAttribute': httpOnlyCookieAttribute,
      'id': id,
      'landingPageDesign':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultLandingPageDesign,
            Map<String, dynamic>
          >(landingPageDesign, (value) => value.toMap()),
      'logoUrl': logoUrl,
      'mfaConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': name,
      'optionsPreflightBypass': optionsPreflightBypass,
      'pathCookieAttribute': pathCookieAttribute,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readServiceTokensFromHeader': readServiceTokensFromHeader,
      'saasApp':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultSaasApp,
            Map<String, dynamic>
          >(saasApp, (value) => value.toMap()),
      'sameSiteCookieAttribute': sameSiteCookieAttribute,
      'scimConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultScimConfig,
            Map<String, dynamic>
          >(scimConfig, (value) => value.toMap()),
      'selfHostedDomains': selfHostedDomains,
      'serviceAuth401Redirect': serviceAuth401Redirect,
      'sessionDuration': sessionDuration,
      'skipAppLauncherLoginPage': skipAppLauncherLoginPage,
      'skipInterstitial': skipInterstitial,
      'tags': tags,
      'targetCriterias':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultTargetCriteria>,
            List<Map<String, dynamic>>
          >(
            targetCriterias,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultTargetCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAuthenticateViaWarp: pulumi.decodeInput(
        map['allowAuthenticateViaWarp'],
        pulumi.decodeBool,
      ),
      allowIframe: pulumi.decodeInput(map['allowIframe'], pulumi.decodeBool),
      allowedIdps: pulumi.decodeInput(
        map['allowedIdps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appLauncherLogoUrl: pulumi.decodeInput(
        map['appLauncherLogoUrl'],
        pulumi.decodeString,
      ),
      appLauncherVisible: pulumi.decodeInput(
        map['appLauncherVisible'],
        pulumi.decodeBool,
      ),
      aud: pulumi.decodeInput(map['aud'], pulumi.decodeString),
      autoRedirectToIdentity: pulumi.decodeInput(
        map['autoRedirectToIdentity'],
        pulumi.decodeBool,
      ),
      bgColor: pulumi.decodeInput(map['bgColor'], pulumi.decodeString),
      corsHeaders: pulumi.decodeObjectInput(
        map['corsHeaders'],
        GetZeroTrustAccessApplicationsResultCorsHeaders.fromMap,
      ),
      customDenyMessage: pulumi.decodeInput(
        map['customDenyMessage'],
        pulumi.decodeString,
      ),
      customDenyUrl: pulumi.decodeInput(
        map['customDenyUrl'],
        pulumi.decodeString,
      ),
      customNonIdentityDenyUrl: pulumi.decodeInput(
        map['customNonIdentityDenyUrl'],
        pulumi.decodeString,
      ),
      customPages: pulumi.decodeInput(
        map['customPages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultDestination.fromMap,
        ),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      enableBindingCookie: pulumi.decodeInput(
        map['enableBindingCookie'],
        pulumi.decodeBool,
      ),
      footerLinks: pulumi.decodeInput(
        map['footerLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultFooterLink.fromMap,
        ),
      ),
      headerBgColor: pulumi.decodeInput(
        map['headerBgColor'],
        pulumi.decodeString,
      ),
      httpOnlyCookieAttribute: pulumi.decodeInput(
        map['httpOnlyCookieAttribute'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      landingPageDesign: pulumi.decodeObjectInput(
        map['landingPageDesign'],
        GetZeroTrustAccessApplicationsResultLandingPageDesign.fromMap,
      ),
      logoUrl: pulumi.decodeInput(map['logoUrl'], pulumi.decodeString),
      mfaConfig: pulumi.decodeObjectInput(
        map['mfaConfig'],
        GetZeroTrustAccessApplicationsResultMfaConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optionsPreflightBypass: pulumi.decodeInput(
        map['optionsPreflightBypass'],
        pulumi.decodeBool,
      ),
      pathCookieAttribute: pulumi.decodeInput(
        map['pathCookieAttribute'],
        pulumi.decodeBool,
      ),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultPolicy.fromMap,
        ),
      ),
      readServiceTokensFromHeader: pulumi.decodeInput(
        map['readServiceTokensFromHeader'],
        pulumi.decodeString,
      ),
      saasApp: pulumi.decodeObjectInput(
        map['saasApp'],
        GetZeroTrustAccessApplicationsResultSaasApp.fromMap,
      ),
      sameSiteCookieAttribute: pulumi.decodeInput(
        map['sameSiteCookieAttribute'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeObjectInput(
        map['scimConfig'],
        GetZeroTrustAccessApplicationsResultScimConfig.fromMap,
      ),
      selfHostedDomains: pulumi.decodeInput(
        map['selfHostedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAuth401Redirect: pulumi.decodeInput(
        map['serviceAuth401Redirect'],
        pulumi.decodeBool,
      ),
      sessionDuration: pulumi.decodeInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      skipAppLauncherLoginPage: pulumi.decodeInput(
        map['skipAppLauncherLoginPage'],
        pulumi.decodeBool,
      ),
      skipInterstitial: pulumi.decodeInput(
        map['skipInterstitial'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetCriterias: pulumi.decodeInput(
        map['targetCriterias'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultTargetCriteria.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
