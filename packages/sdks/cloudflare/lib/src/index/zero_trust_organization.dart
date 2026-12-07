import 'package:pulumi/pulumi.dart' as pulumi;
import 'zero_trust_organization_args.dart';
import 'zero_trust_organization_custom_pages.dart';
import 'zero_trust_organization_login_design.dart';
import 'zero_trust_organization_mfa_config.dart';
import 'zero_trust_organization_mfa_piv_key_requirements.dart';
import 'zero_trust_organization_service_token_inactivity.dart';
import 'zero_trust_organization_state.dart';

/// Accepted Permissions
///
/// - `Access: Organizations Read`
/// - `Access: Organizations Revoke`
/// - `Access: Organizations Write`
/// - `Access: Organizations, Identity Providers, and Groups Read`
/// - `Access: Organizations, Identity Providers, and Groups Revoke`
/// - `Access: Organizations, Identity Providers, and Groups Write`
/// - `Zero Trust Read`
/// - `Zero Trust Write`
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleZeroTrustOrganization = new cloudflare.ZeroTrustOrganization("example_zero_trust_organization", {
///     zoneId: "zone_id",
///     allowAuthenticateViaWarp: true,
///     authDomain: "test.cloudflareaccess.com",
///     autoRedirectToIdentity: true,
///     customPages: {
///         forbidden: "699d98642c564d2e855e9661899b7252",
///         identityDenied: "699d98642c564d2e855e9661899b7252",
///     },
///     denyUnmatchedRequests: true,
///     denyUnmatchedRequestsExemptedZoneNames: ["example.com"],
///     disableEndUserAppCreation: false,
///     isUiReadOnly: true,
///     loginDesign: {
///         backgroundColor: "#c5ed1b",
///         footerText: "This is an example description.",
///         headerText: "This is an example description.",
///         logoPath: "https://example.com/logo.png",
///         textColor: "#c5ed1b",
///     },
///     mfaConfig: {
///         allowedAuthenticators: [
///             "totp",
///             "biometrics",
///             "security_key",
///         ],
///         amrMatchingSessionDuration: "12h",
///         requiredAaguids: "2fc0579f-8113-47ea-b116-bb5a8db9202a",
///         sessionDuration: "24h",
///     },
///     mfaPivKeyRequirements: {
///         pinPolicy: "always",
///         requireFipsDevice: true,
///         sshKeySizes: [
///             256,
///             2048,
///         ],
///         sshKeyTypes: [
///             "ecdsa",
///             "rsa",
///         ],
///         touchPolicy: "always",
///     },
///     mfaRequiredForAllApps: false,
///     name: "Widget Corps Internal Applications",
///     serviceTokenInactivity: {
///         action: "disable",
///         enabled: true,
///         inactivityThresholdDays: 30,
///     },
///     sessionDuration: "24h",
///     strictServiceTokenAuth: true,
///     uiReadOnlyToggleReason: "Temporarily turn off the UI read only lock to make a change via the UI",
///     userSeatExpirationInactiveTime: "730h",
///     warpAuthNonBrowser401: false,
///     warpAuthSessionDuration: "24h",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_zero_trust_organization = cloudflare.ZeroTrustOrganization("example_zero_trust_organization",
///     zone_id="zone_id",
///     allow_authenticate_via_warp=True,
///     auth_domain="test.cloudflareaccess.com",
///     auto_redirect_to_identity=True,
///     custom_pages={
///         "forbidden": "699d98642c564d2e855e9661899b7252",
///         "identity_denied": "699d98642c564d2e855e9661899b7252",
///     },
///     deny_unmatched_requests=True,
///     deny_unmatched_requests_exempted_zone_names=["example.com"],
///     disable_end_user_app_creation=False,
///     is_ui_read_only=True,
///     login_design={
///         "background_color": "#c5ed1b",
///         "footer_text": "This is an example description.",
///         "header_text": "This is an example description.",
///         "logo_path": "https://example.com/logo.png",
///         "text_color": "#c5ed1b",
///     },
///     mfa_config={
///         "allowed_authenticators": [
///             "totp",
///             "biometrics",
///             "security_key",
///         ],
///         "amr_matching_session_duration": "12h",
///         "required_aaguids": "2fc0579f-8113-47ea-b116-bb5a8db9202a",
///         "session_duration": "24h",
///     },
///     mfa_piv_key_requirements={
///         "pin_policy": "always",
///         "require_fips_device": True,
///         "ssh_key_sizes": [
///             256,
///             2048,
///         ],
///         "ssh_key_types": [
///             "ecdsa",
///             "rsa",
///         ],
///         "touch_policy": "always",
///     },
///     mfa_required_for_all_apps=False,
///     name="Widget Corps Internal Applications",
///     service_token_inactivity={
///         "action": "disable",
///         "enabled": True,
///         "inactivity_threshold_days": 30,
///     },
///     session_duration="24h",
///     strict_service_token_auth=True,
///     ui_read_only_toggle_reason="Temporarily turn off the UI read only lock to make a change via the UI",
///     user_seat_expiration_inactive_time="730h",
///     warp_auth_non_browser401=False,
///     warp_auth_session_duration="24h")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleZeroTrustOrganization = new Cloudflare.ZeroTrustOrganization("example_zero_trust_organization", new()
///     {
///         ZoneId = "zone_id",
///         AllowAuthenticateViaWarp = true,
///         AuthDomain = "test.cloudflareaccess.com",
///         AutoRedirectToIdentity = true,
///         CustomPages = new Cloudflare.Inputs.ZeroTrustOrganizationCustomPagesArgs
///         {
///             Forbidden = "699d98642c564d2e855e9661899b7252",
///             IdentityDenied = "699d98642c564d2e855e9661899b7252",
///         },
///         DenyUnmatchedRequests = true,
///         DenyUnmatchedRequestsExemptedZoneNames = new[]
///         {
///             "example.com",
///         },
///         DisableEndUserAppCreation = false,
///         IsUiReadOnly = true,
///         LoginDesign = new Cloudflare.Inputs.ZeroTrustOrganizationLoginDesignArgs
///         {
///             BackgroundColor = "#c5ed1b",
///             FooterText = "This is an example description.",
///             HeaderText = "This is an example description.",
///             LogoPath = "https://example.com/logo.png",
///             TextColor = "#c5ed1b",
///         },
///         MfaConfig = new Cloudflare.Inputs.ZeroTrustOrganizationMfaConfigArgs
///         {
///             AllowedAuthenticators = new[]
///             {
///                 "totp",
///                 "biometrics",
///                 "security_key",
///             },
///             AmrMatchingSessionDuration = "12h",
///             RequiredAaguids = "2fc0579f-8113-47ea-b116-bb5a8db9202a",
///             SessionDuration = "24h",
///         },
///         MfaPivKeyRequirements = new Cloudflare.Inputs.ZeroTrustOrganizationMfaPivKeyRequirementsArgs
///         {
///             PinPolicy = "always",
///             RequireFipsDevice = true,
///             SshKeySizes = new[]
///             {
///                 256,
///                 2048,
///             },
///             SshKeyTypes = new[]
///             {
///                 "ecdsa",
///                 "rsa",
///             },
///             TouchPolicy = "always",
///         },
///         MfaRequiredForAllApps = false,
///         Name = "Widget Corps Internal Applications",
///         ServiceTokenInactivity = new Cloudflare.Inputs.ZeroTrustOrganizationServiceTokenInactivityArgs
///         {
///             Action = "disable",
///             Enabled = true,
///             InactivityThresholdDays = 30,
///         },
///         SessionDuration = "24h",
///         StrictServiceTokenAuth = true,
///         UiReadOnlyToggleReason = "Temporarily turn off the UI read only lock to make a change via the UI",
///         UserSeatExpirationInactiveTime = "730h",
///         WarpAuthNonBrowser401 = false,
///         WarpAuthSessionDuration = "24h",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-cloudflare/sdk/v6/go/cloudflare"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudflare.NewZeroTrustOrganization(ctx, "example_zero_trust_organization", &cloudflare.ZeroTrustOrganizationArgs{
/// 			ZoneId:                   pulumi.String("zone_id"),
/// 			AllowAuthenticateViaWarp: pulumi.Bool(true),
/// 			AuthDomain:               pulumi.String("test.cloudflareaccess.com"),
/// 			AutoRedirectToIdentity:   pulumi.Bool(true),
/// 			CustomPages: &cloudflare.ZeroTrustOrganizationCustomPagesArgs{
/// 				Forbidden:      pulumi.String("699d98642c564d2e855e9661899b7252"),
/// 				IdentityDenied: pulumi.String("699d98642c564d2e855e9661899b7252"),
/// 			},
/// 			DenyUnmatchedRequests: pulumi.Bool(true),
/// 			DenyUnmatchedRequestsExemptedZoneNames: pulumi.StringArray{
/// 				pulumi.String("example.com"),
/// 			},
/// 			DisableEndUserAppCreation: pulumi.Bool(false),
/// 			IsUiReadOnly:              pulumi.Bool(true),
/// 			LoginDesign: &cloudflare.ZeroTrustOrganizationLoginDesignArgs{
/// 				BackgroundColor: pulumi.String("#c5ed1b"),
/// 				FooterText:      pulumi.String("This is an example description."),
/// 				HeaderText:      pulumi.String("This is an example description."),
/// 				LogoPath:        pulumi.String("https://example.com/logo.png"),
/// 				TextColor:       pulumi.String("#c5ed1b"),
/// 			},
/// 			MfaConfig: &cloudflare.ZeroTrustOrganizationMfaConfigArgs{
/// 				AllowedAuthenticators: pulumi.StringArray{
/// 					pulumi.String("totp"),
/// 					pulumi.String("biometrics"),
/// 					pulumi.String("security_key"),
/// 				},
/// 				AmrMatchingSessionDuration: pulumi.String("12h"),
/// 				RequiredAaguids:            pulumi.String("2fc0579f-8113-47ea-b116-bb5a8db9202a"),
/// 				SessionDuration:            pulumi.String("24h"),
/// 			},
/// 			MfaPivKeyRequirements: &cloudflare.ZeroTrustOrganizationMfaPivKeyRequirementsArgs{
/// 				PinPolicy:         pulumi.String("always"),
/// 				RequireFipsDevice: pulumi.Bool(true),
/// 				SshKeySizes: pulumi.IntArray{
/// 					pulumi.Int(256),
/// 					pulumi.Int(2048),
/// 				},
/// 				SshKeyTypes: pulumi.StringArray{
/// 					pulumi.String("ecdsa"),
/// 					pulumi.String("rsa"),
/// 				},
/// 				TouchPolicy: pulumi.String("always"),
/// 			},
/// 			MfaRequiredForAllApps: pulumi.Bool(false),
/// 			Name:                  pulumi.String("Widget Corps Internal Applications"),
/// 			ServiceTokenInactivity: &cloudflare.ZeroTrustOrganizationServiceTokenInactivityArgs{
/// 				Action:                  pulumi.String("disable"),
/// 				Enabled:                 pulumi.Bool(true),
/// 				InactivityThresholdDays: pulumi.Int(30),
/// 			},
/// 			SessionDuration:                pulumi.String("24h"),
/// 			StrictServiceTokenAuth:         pulumi.Bool(true),
/// 			UiReadOnlyToggleReason:         pulumi.String("Temporarily turn off the UI read only lock to make a change via the UI"),
/// 			UserSeatExpirationInactiveTime: pulumi.String("730h"),
/// 			WarpAuthNonBrowser401:          pulumi.Bool(false),
/// 			WarpAuthSessionDuration:        pulumi.String("24h"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     cloudflare = {
///       source = "pulumi/cloudflare"
///     }
///   }
/// }
///
/// resource "cloudflare_zero_trust_organization" "example_zero_trust_organization" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   zone_id                     = "zone_id"
///   allow_authenticate_via_warp = true
///   auth_domain                 = "test.cloudflareaccess.com"
///   auto_redirect_to_identity   = true
///   custom_pages = {
///     forbidden       = "699d98642c564d2e855e9661899b7252"
///     identity_denied = "699d98642c564d2e855e9661899b7252"
///   }
///   deny_unmatched_requests                     = true
///   deny_unmatched_requests_exempted_zone_names = ["example.com"]
///   disable_end_user_app_creation               = false
///   is_ui_read_only                             = true
///   login_design = {
///     background_color = "#c5ed1b"
///     footer_text      = "This is an example description."
///     header_text      = "This is an example description."
///     logo_path        = "https://example.com/logo.png"
///     text_color       = "#c5ed1b"
///   }
///   mfa_config = {
///     allowed_authenticators        = ["totp", "biometrics", "security_key"]
///     amr_matching_session_duration = "12h"
///     required_aaguids              = "2fc0579f-8113-47ea-b116-bb5a8db9202a"
///     session_duration              = "24h"
///   }
///   mfa_piv_key_requirements = {
///     pin_policy          = "always"
///     require_fips_device = true
///     ssh_key_sizes       = [256, 2048]
///     ssh_key_types       = ["ecdsa", "rsa"]
///     touch_policy        = "always"
///   }
///   mfa_required_for_all_apps = false
///   name                      = "Widget Corps Internal Applications"
///   service_token_inactivity = {
///     action                    = "disable"
///     enabled                   = true
///     inactivity_threshold_days = 30
///   }
///   session_duration                   = "24h"
///   strict_service_token_auth          = true
///   ui_read_only_toggle_reason         = "Temporarily turn off the UI read only lock to make a change via the UI"
///   user_seat_expiration_inactive_time = "730h"
///   warp_auth_non_browser_401          = false
///   warp_auth_session_duration         = "24h"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.ZeroTrustOrganization;
/// import com.pulumi.cloudflare.ZeroTrustOrganizationArgs;
/// import com.pulumi.cloudflare.inputs.ZeroTrustOrganizationCustomPagesArgs;
/// import com.pulumi.cloudflare.inputs.ZeroTrustOrganizationLoginDesignArgs;
/// import com.pulumi.cloudflare.inputs.ZeroTrustOrganizationMfaConfigArgs;
/// import com.pulumi.cloudflare.inputs.ZeroTrustOrganizationMfaPivKeyRequirementsArgs;
/// import com.pulumi.cloudflare.inputs.ZeroTrustOrganizationServiceTokenInactivityArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var exampleZeroTrustOrganization = new ZeroTrustOrganization("exampleZeroTrustOrganization", ZeroTrustOrganizationArgs.builder()
///             .zoneId("zone_id")
///             .allowAuthenticateViaWarp(true)
///             .authDomain("test.cloudflareaccess.com")
///             .autoRedirectToIdentity(true)
///             .customPages(ZeroTrustOrganizationCustomPagesArgs.builder()
///                 .forbidden("699d98642c564d2e855e9661899b7252")
///                 .identityDenied("699d98642c564d2e855e9661899b7252")
///                 .build())
///             .denyUnmatchedRequests(true)
///             .denyUnmatchedRequestsExemptedZoneNames("example.com")
///             .disableEndUserAppCreation(false)
///             .isUiReadOnly(true)
///             .loginDesign(ZeroTrustOrganizationLoginDesignArgs.builder()
///                 .backgroundColor("#c5ed1b")
///                 .footerText("This is an example description.")
///                 .headerText("This is an example description.")
///                 .logoPath("https://example.com/logo.png")
///                 .textColor("#c5ed1b")
///                 .build())
///             .mfaConfig(ZeroTrustOrganizationMfaConfigArgs.builder()
///                 .allowedAuthenticators(
///                     "totp",
///                     "biometrics",
///                     "security_key")
///                 .amrMatchingSessionDuration("12h")
///                 .requiredAaguids("2fc0579f-8113-47ea-b116-bb5a8db9202a")
///                 .sessionDuration("24h")
///                 .build())
///             .mfaPivKeyRequirements(ZeroTrustOrganizationMfaPivKeyRequirementsArgs.builder()
///                 .pinPolicy("always")
///                 .requireFipsDevice(true)
///                 .sshKeySizes(
///                     256,
///                     2048)
///                 .sshKeyTypes(
///                     "ecdsa",
///                     "rsa")
///                 .touchPolicy("always")
///                 .build())
///             .mfaRequiredForAllApps(false)
///             .name("Widget Corps Internal Applications")
///             .serviceTokenInactivity(ZeroTrustOrganizationServiceTokenInactivityArgs.builder()
///                 .action("disable")
///                 .enabled(true)
///                 .inactivityThresholdDays(30)
///                 .build())
///             .sessionDuration("24h")
///             .strictServiceTokenAuth(true)
///             .uiReadOnlyToggleReason("Temporarily turn off the UI read only lock to make a change via the UI")
///             .userSeatExpirationInactiveTime("730h")
///             .warpAuthNonBrowser401(false)
///             .warpAuthSessionDuration("24h")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleZeroTrustOrganization:
///     type: cloudflare:ZeroTrustOrganization
///     name: example_zero_trust_organization
///     properties:
///       zoneId: zone_id
///       allowAuthenticateViaWarp: true
///       authDomain: test.cloudflareaccess.com
///       autoRedirectToIdentity: true
///       customPages:
///         forbidden: 699d98642c564d2e855e9661899b7252
///         identityDenied: 699d98642c564d2e855e9661899b7252
///       denyUnmatchedRequests: true
///       denyUnmatchedRequestsExemptedZoneNames:
///         - example.com
///       disableEndUserAppCreation: false
///       isUiReadOnly: true
///       loginDesign:
///         backgroundColor: '#c5ed1b'
///         footerText: This is an example description.
///         headerText: This is an example description.
///         logoPath: https://example.com/logo.png
///         textColor: '#c5ed1b'
///       mfaConfig:
///         allowedAuthenticators:
///           - totp
///           - biometrics
///           - security_key
///         amrMatchingSessionDuration: 12h
///         requiredAaguids: 2fc0579f-8113-47ea-b116-bb5a8db9202a
///         sessionDuration: 24h
///       mfaPivKeyRequirements:
///         pinPolicy: always
///         requireFipsDevice: true
///         sshKeySizes:
///           - 256
///           - 2048
///         sshKeyTypes:
///           - ecdsa
///           - rsa
///         touchPolicy: always
///       mfaRequiredForAllApps: false
///       name: Widget Corps Internal Applications
///       serviceTokenInactivity:
///         action: disable
///         enabled: true
///         inactivityThresholdDays: 30
///       sessionDuration: 24h
///       strictServiceTokenAuth: true
///       uiReadOnlyToggleReason: Temporarily turn off the UI read only lock to make a change via the UI
///       userSeatExpirationInactiveTime: 730h
///       warpAuthNonBrowser401: false
///       warpAuthSessionDuration: 24h
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/zeroTrustOrganization:ZeroTrustOrganization example '<account_id>'
/// ```
class ZeroTrustOrganization extends pulumi.CustomResource {
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  late final pulumi.Output<String?> accountId;
  /// When set to true, users can authenticate via WARP for any application in your organization. Application settings will take precedence over this value.
  late final pulumi.Output<bool> allowAuthenticateViaWarp;
  /// The unique subdomain assigned to your Zero Trust organization. If omitted on creation, a unique subdomain is auto-generated in the format `adjective-noun-hex4` (e.g. `frosty-moon-7a3b.cloudflareaccess.com`).
  late final pulumi.Output<String?> authDomain;
  /// When set to `true`, users skip the identity provider selection step during login.
  late final pulumi.Output<bool> autoRedirectToIdentity;
  late final pulumi.Output<ZeroTrustOrganizationCustomPages?> customPages;
  /// Determines whether to deny all requests to Cloudflare-protected resources that lack an associated Access application. If enabled, you must explicitly configure an Access application and policy to allow traffic to your Cloudflare-protected resources. For domains you want to be public across all subdomains, add the domain to the `denyUnmatchedRequestsExemptedZoneNames` array.
  late final pulumi.Output<bool?> denyUnmatchedRequests;
  /// Contains zone names to exempt from the `denyUnmatchedRequests` feature. Requests to a subdomain in an exempted zone will block unauthenticated traffic by default if there is a configured Access application and policy that matches the request.
  late final pulumi.Output<List<String>?> denyUnmatchedRequestsExemptedZoneNames;
  /// Whether creation of end user applications is disabled for this organization.
  late final pulumi.Output<bool> disableEndUserAppCreation;
  /// Lock all settings as Read-Only in the Dashboard, regardless of user permission. Updates may only be made via the API or Terraform for this account when enabled.
  late final pulumi.Output<bool> isUiReadOnly;
  late final pulumi.Output<ZeroTrustOrganizationLoginDesign?> loginDesign;
  /// Configures multi-factor authentication (MFA) settings for an organization.
  late final pulumi.Output<ZeroTrustOrganizationMfaConfig?> mfaConfig;
  /// Indicates if this organization can enforce multi-factor authentication (MFA) requirements at the application and policy level.
  late final pulumi.Output<bool> mfaConfigurationAllowed;
  /// Configures PIV key requirements for MFA using hardware security keys.
  late final pulumi.Output<ZeroTrustOrganizationMfaPivKeyRequirements?> mfaPivKeyRequirements;
  /// Determines whether global MFA settings apply to applications by default. The organization must have MFA enabled with at least one authentication method and a session duration configured. Note: 'allowed*authenticators' cannot contain only the infrastructure SSH authenticators ('piv*key' and 'ssh*fido2*key') if the organization has any non-infrastructure applications.
  late final pulumi.Output<bool> mfaRequiredForAllApps;
  /// The name of your Zero Trust organization. When omitted on creation, defaults to the provided auth_domain; when both are omitted, defaults to the auto-generated subdomain slug (e.g. frosty-moon-7a3b).
  late final pulumi.Output<String?> name;
  /// Configures automatic enforcement for inactive service tokens. A service token is inactive if no policy references it, and it has not successfully authenticated with an Access application during the selected inactivity period. This setting applies to every service token in your Zero Trust account.
  late final pulumi.Output<ZeroTrustOrganizationServiceTokenInactivity?> serviceTokenInactivity;
  /// The amount of time that tokens issued for applications will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h.
  late final pulumi.Output<String?> sessionDuration;
  /// Enables new behaviors for requests made with Access service tokens. Unauthorized requests emit audit logs, and return a 401 or 403 status code in the response instead of redirecting to the login page. Successful requests no longer receive a CF_Authorization cookie in the response. Zero Trust organizations created on or after October 5, 2026 will have this setting enabled by default, and cannot disable it.
  late final pulumi.Output<bool> strictServiceTokenAuth;
  /// The account tags of organizations trusted by this organization for policy and device posture sharing.
  late final pulumi.Output<List<String>> trustedAccounts;
  /// A description of the reason why the UI read only field is being toggled.
  late final pulumi.Output<String> uiReadOnlyToggleReason;
  /// The amount of time a user seat is inactive before it expires. When the user seat exceeds the set time of inactivity, the user is removed as an active seat and no longer counts against your Teams seat count.  Minimum value for this setting is 1 month (730h). Must be in the format `300ms` or `2h45m`. Valid time units are: `ns`, `us` (or `µs`), `ms`, `s`, `m`, `h`.
  late final pulumi.Output<String?> userSeatExpirationInactiveTime;
  /// When enabled, unsuccessful WARP authentication requests with a non-HTML Accept header return a 401 response instead of redirecting to the login page.
  late final pulumi.Output<bool> warpAuthNonBrowser401;
  /// The amount of time that tokens issued for applications will be valid. Must be in the format `30m` or `2h45m`. Valid time units are: m, h.
  late final pulumi.Output<String?> warpAuthSessionDuration;
  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  late final pulumi.Output<String?> zoneId;

  /// Creates a new [ZeroTrustOrganization].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ZeroTrustOrganization]. {@macro pulumi_index_zero_trust_organization_zero_trust_organization_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ZeroTrustOrganization(
    String name, {
    ZeroTrustOrganizationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/zeroTrustOrganization:ZeroTrustOrganization',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
        ) {
    accountId = registerOutput<String?>('accountId');
    allowAuthenticateViaWarp = registerOutput<bool>('allowAuthenticateViaWarp');
    authDomain = registerOutput<String?>('authDomain');
    autoRedirectToIdentity = registerOutput<bool>('autoRedirectToIdentity');
    customPages = registerOutput<ZeroTrustOrganizationCustomPages?>('customPages', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationCustomPages.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    denyUnmatchedRequests = registerOutput<bool?>('denyUnmatchedRequests');
    denyUnmatchedRequestsExemptedZoneNames = registerOutput<List<String>?>('denyUnmatchedRequestsExemptedZoneNames', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    disableEndUserAppCreation = registerOutput<bool>('disableEndUserAppCreation');
    isUiReadOnly = registerOutput<bool>('isUiReadOnly');
    loginDesign = registerOutput<ZeroTrustOrganizationLoginDesign?>('loginDesign', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationLoginDesign.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfig = registerOutput<ZeroTrustOrganizationMfaConfig?>('mfaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfigurationAllowed = registerOutput<bool>('mfaConfigurationAllowed');
    mfaPivKeyRequirements = registerOutput<ZeroTrustOrganizationMfaPivKeyRequirements?>('mfaPivKeyRequirements', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaPivKeyRequirements.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaRequiredForAllApps = registerOutput<bool>('mfaRequiredForAllApps');
    this.name = registerOutput<String?>('name');
    serviceTokenInactivity = registerOutput<ZeroTrustOrganizationServiceTokenInactivity?>('serviceTokenInactivity', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationServiceTokenInactivity.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    sessionDuration = registerOutput<String?>('sessionDuration');
    strictServiceTokenAuth = registerOutput<bool>('strictServiceTokenAuth');
    trustedAccounts = registerOutput<List<String>>('trustedAccounts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    uiReadOnlyToggleReason = registerOutput<String>('uiReadOnlyToggleReason');
    userSeatExpirationInactiveTime = registerOutput<String?>('userSeatExpirationInactiveTime');
    warpAuthNonBrowser401 = registerOutput<bool>('warpAuthNonBrowser401');
    warpAuthSessionDuration = registerOutput<String?>('warpAuthSessionDuration');
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Gets an existing [ZeroTrustOrganization] resource's state with the given [name] and [id].
  static ZeroTrustOrganization get(
    String name,
    pulumi.Input<String> id, {
    ZeroTrustOrganizationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ZeroTrustOrganization._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ZeroTrustOrganization._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/zeroTrustOrganization:ZeroTrustOrganization',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    accountId = registerOutput<String?>('accountId');
    allowAuthenticateViaWarp = registerOutput<bool>('allowAuthenticateViaWarp');
    authDomain = registerOutput<String?>('authDomain');
    autoRedirectToIdentity = registerOutput<bool>('autoRedirectToIdentity');
    customPages = registerOutput<ZeroTrustOrganizationCustomPages?>('customPages', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationCustomPages.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    denyUnmatchedRequests = registerOutput<bool?>('denyUnmatchedRequests');
    denyUnmatchedRequestsExemptedZoneNames = registerOutput<List<String>?>('denyUnmatchedRequestsExemptedZoneNames', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    disableEndUserAppCreation = registerOutput<bool>('disableEndUserAppCreation');
    isUiReadOnly = registerOutput<bool>('isUiReadOnly');
    loginDesign = registerOutput<ZeroTrustOrganizationLoginDesign?>('loginDesign', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationLoginDesign.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfig = registerOutput<ZeroTrustOrganizationMfaConfig?>('mfaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfigurationAllowed = registerOutput<bool>('mfaConfigurationAllowed');
    mfaPivKeyRequirements = registerOutput<ZeroTrustOrganizationMfaPivKeyRequirements?>('mfaPivKeyRequirements', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaPivKeyRequirements.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaRequiredForAllApps = registerOutput<bool>('mfaRequiredForAllApps');
    this.name = registerOutput<String?>('name');
    serviceTokenInactivity = registerOutput<ZeroTrustOrganizationServiceTokenInactivity?>('serviceTokenInactivity', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationServiceTokenInactivity.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    sessionDuration = registerOutput<String?>('sessionDuration');
    strictServiceTokenAuth = registerOutput<bool>('strictServiceTokenAuth');
    trustedAccounts = registerOutput<List<String>>('trustedAccounts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    uiReadOnlyToggleReason = registerOutput<String>('uiReadOnlyToggleReason');
    userSeatExpirationInactiveTime = registerOutput<String?>('userSeatExpirationInactiveTime');
    warpAuthNonBrowser401 = registerOutput<bool>('warpAuthNonBrowser401');
    warpAuthSessionDuration = registerOutput<String?>('warpAuthSessionDuration');
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Creates a typed reference to an existing [ZeroTrustOrganization] resource.
  ZeroTrustOrganization.reference(String urn)
    : super(
        'cloudflare:index/zeroTrustOrganization:ZeroTrustOrganization',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String?>('accountId');
    allowAuthenticateViaWarp = registerOutput<bool>('allowAuthenticateViaWarp');
    authDomain = registerOutput<String?>('authDomain');
    autoRedirectToIdentity = registerOutput<bool>('autoRedirectToIdentity');
    customPages = registerOutput<ZeroTrustOrganizationCustomPages?>('customPages', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationCustomPages.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    denyUnmatchedRequests = registerOutput<bool?>('denyUnmatchedRequests');
    denyUnmatchedRequestsExemptedZoneNames = registerOutput<List<String>?>('denyUnmatchedRequestsExemptedZoneNames', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    disableEndUserAppCreation = registerOutput<bool>('disableEndUserAppCreation');
    isUiReadOnly = registerOutput<bool>('isUiReadOnly');
    loginDesign = registerOutput<ZeroTrustOrganizationLoginDesign?>('loginDesign', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationLoginDesign.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfig = registerOutput<ZeroTrustOrganizationMfaConfig?>('mfaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaConfigurationAllowed = registerOutput<bool>('mfaConfigurationAllowed');
    mfaPivKeyRequirements = registerOutput<ZeroTrustOrganizationMfaPivKeyRequirements?>('mfaPivKeyRequirements', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationMfaPivKeyRequirements.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mfaRequiredForAllApps = registerOutput<bool>('mfaRequiredForAllApps');
    this.name = registerOutput<String?>('name');
    serviceTokenInactivity = registerOutput<ZeroTrustOrganizationServiceTokenInactivity?>('serviceTokenInactivity', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ZeroTrustOrganizationServiceTokenInactivity.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    sessionDuration = registerOutput<String?>('sessionDuration');
    strictServiceTokenAuth = registerOutput<bool>('strictServiceTokenAuth');
    trustedAccounts = registerOutput<List<String>>('trustedAccounts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    uiReadOnlyToggleReason = registerOutput<String>('uiReadOnlyToggleReason');
    userSeatExpirationInactiveTime = registerOutput<String?>('userSeatExpirationInactiveTime');
    warpAuthNonBrowser401 = registerOutput<bool>('warpAuthNonBrowser401');
    warpAuthSessionDuration = registerOutput<String?>('warpAuthSessionDuration');
    zoneId = registerOutput<String?>('zoneId');
  }
}
