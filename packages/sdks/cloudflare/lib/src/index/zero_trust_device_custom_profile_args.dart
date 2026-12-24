// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_custom_profile_browser_extension_config.dart';
import 'zero_trust_device_custom_profile_dns_search_suffix.dart';
import 'zero_trust_device_custom_profile_exclude.dart';
import 'zero_trust_device_custom_profile_global_acceleration.dart';
import 'zero_trust_device_custom_profile_include.dart';
import 'zero_trust_device_custom_profile_service_mode_v2.dart';
import 'zero_trust_device_custom_profile_virtual_networks.dart';

/// {@template pulumi_index_zero_trust_device_custom_profile_zero_trust_device_custom_profile_args_doc}
/// The set of arguments for ZeroTrustDeviceCustomProfile.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_custom_profile_zero_trust_device_custom_profile_args_doc}
class const ZeroTrustDeviceCustomProfileArgs({
  required final pulumi.Input<String> accountId,

  /// Whether to allow the user to switch WARP between modes.
  final pulumi.Input<bool?>? allowModeSwitch,

  /// Whether to receive update notifications when a new version of the client is available.
  final pulumi.Input<bool?>? allowUpdates,

  /// Whether to allow devices to leave the organization.
  final pulumi.Input<bool?>? allowedToLeave,

  /// Deprecated and unused. This field is ignored by the server.
  final pulumi.Input<List<Map<String, String>>?>? alwaysExcludes,

  /// Deprecated and unused. This field is ignored by the server.
  final pulumi.Input<List<Map<String, String>>?>? alwaysIncludes,

  /// The amount of time in seconds to reconnect after having been disabled.
  final pulumi.Input<double?>? autoConnect,

  /// Browser extension proxy settings. Required when profile*type is browser*extension and invalid for WARP profiles.
  final pulumi.Input<ZeroTrustDeviceCustomProfileBrowserExtensionConfig?>?
  browserExtensionConfig,

  /// Turn on the captive portal after the specified amount of time.
  final pulumi.Input<double?>? captivePortal,

  /// A description of the policy.
  final pulumi.Input<String?>? description,

  /// If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  final pulumi.Input<bool?>? disableAutoFallback,

  /// List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  final pulumi.Input<List<ZeroTrustDeviceCustomProfileDnsSearchSuffix>?>?
  dnsSearchSuffixes,

  /// Determines whether the WARP client can silently reauthenticate the user with device credentials (Microsoft Entra) instead of prompting for browser-based reauthentication.
  final pulumi.Input<bool?>? enableDeviceCredentialAuthentication,

  /// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel interface. (Windows only). NetBT is disabled by default for security reasons.
  final pulumi.Input<bool?>? enableNetbt,

  /// Whether the policy will be applied to matching devices.
  final pulumi.Input<bool?>? enabled,

  /// Whether to add Microsoft IPs to Split Tunnel exclusions.
  final pulumi.Input<bool?>? excludeOfficeIps,

  /// List of routes excluded in the WARP client's tunnel. Both 'exclude' and 'include' cannot be set in the same request.
  final pulumi.Input<List<ZeroTrustDeviceCustomProfileExclude>?>? excludes,

  /// Global Acceleration settings for China. When configured, WARP clients connect to the Global Accelerator addresses instead of the default ones. Please contact your account representative to enable this feature on your account. See https://developers.cloudflare.com/china-network/concepts/global-acceleration/.
  final pulumi.Input<ZeroTrustDeviceCustomProfileGlobalAcceleration?>?
  globalAcceleration,

  /// List of routes included in the WARP client's tunnel. Both 'exclude' and 'include' cannot be set in the same request.
  final pulumi.Input<List<ZeroTrustDeviceCustomProfileInclude>?>? includes,

  /// The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Set to null to unset.
  final pulumi.Input<double?>? lanAllowMinutes,

  /// The size of the subnet for the local access network. Set to null to unset.
  final pulumi.Input<double?>? lanAllowSubnetSize,

  /// The wirefilter expression to match devices. Available values: "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.service*token*uuid", "identity.saml_attributes", "network", "os.name", "os.version", "device.tags".
  final pulumi.Input<String?>? match,

  /// The name of the device settings profile.
  required final pulumi.Input<String> name,

  /// The precedence of the policy. Lower values indicate higher precedence. Policies will be evaluated in ascending order of this field.
  final pulumi.Input<double?>? precedence,

  /// The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// Available values: "warp", "browserExtension".
  final pulumi.Input<String?>? profileType,

  /// Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  final pulumi.Input<bool?>? registerInterfaceIpWithDns,

  /// Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  final pulumi.Input<bool?>? sccmVpnBoundarySupport,
  final pulumi.Input<ZeroTrustDeviceCustomProfileServiceModeV2?>? serviceModeV2,

  /// Deprecated and unused. This field is ignored by the server.
  final pulumi.Input<Map<String, String>?>? speedTestSettings,

  /// The URL to launch when the Send Feedback button is clicked.
  final pulumi.Input<String?>? supportUrl,

  /// Whether to allow the user to turn off the WARP switch and disconnect the client.
  final pulumi.Input<bool?>? switchLocked,

  /// Determines which tunnel protocol to use.
  final pulumi.Input<String?>? tunnelProtocol,

  /// Determines whether uninstalling the WARP client requires an override code. (Windows only).
  final pulumi.Input<bool?>? uninstallProtection,

  /// Virtual network access settings for the device.
  final pulumi.Input<ZeroTrustDeviceCustomProfileVirtualNetworks?>?
  virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'allowModeSwitch': ?allowModeSwitch,
      'allowUpdates': ?allowUpdates,
      'allowedToLeave': ?allowedToLeave,
      'alwaysExcludes': ?alwaysExcludes,
      'alwaysIncludes': ?alwaysIncludes,
      'autoConnect': ?autoConnect,
      'browserExtensionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceCustomProfileBrowserExtensionConfig,
            Map<String, dynamic>
          >(browserExtensionConfig, (value) => value.toMap()),
      'captivePortal': ?captivePortal,
      'description': ?description,
      'disableAutoFallback': ?disableAutoFallback,
      'dnsSearchSuffixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceCustomProfileDnsSearchSuffix>,
            List<Map<String, dynamic>>
          >(
            dnsSearchSuffixes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceCustomProfileDnsSearchSuffix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableDeviceCredentialAuthentication':
          ?enableDeviceCredentialAuthentication,
      'enableNetbt': ?enableNetbt,
      'enabled': ?enabled,
      'excludeOfficeIps': ?excludeOfficeIps,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceCustomProfileExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceCustomProfileExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalAcceleration':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceCustomProfileGlobalAcceleration,
            Map<String, dynamic>
          >(globalAcceleration, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceCustomProfileInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceCustomProfileInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lanAllowMinutes': ?lanAllowMinutes,
      'lanAllowSubnetSize': ?lanAllowSubnetSize,
      'match': ?match,
      'name': name,
      'precedence': ?precedence,
      'profileType': ?profileType,
      'registerInterfaceIpWithDns': ?registerInterfaceIpWithDns,
      'sccmVpnBoundarySupport': ?sccmVpnBoundarySupport,
      'serviceModeV2':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceCustomProfileServiceModeV2,
            Map<String, dynamic>
          >(serviceModeV2, (value) => value.toMap()),
      'speedTestSettings': ?speedTestSettings,
      'supportUrl': ?supportUrl,
      'switchLocked': ?switchLocked,
      'tunnelProtocol': ?tunnelProtocol,
      'uninstallProtection': ?uninstallProtection,
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceCustomProfileVirtualNetworks,
            Map<String, dynamic>
          >(virtualNetworks, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      allowModeSwitch: pulumi.decodeOptionalInput(
        map['allowModeSwitch'],
        pulumi.decodeBool,
      ),
      allowUpdates: pulumi.decodeOptionalInput(
        map['allowUpdates'],
        pulumi.decodeBool,
      ),
      allowedToLeave: pulumi.decodeOptionalInput(
        map['allowedToLeave'],
        pulumi.decodeBool,
      ),
      alwaysExcludes: pulumi.decodeOptionalInput(
        map['alwaysExcludes'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      alwaysIncludes: pulumi.decodeOptionalInput(
        map['alwaysIncludes'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      autoConnect: pulumi.decodeOptionalInput(
        map['autoConnect'],
        pulumi.decodeNumber,
      ),
      browserExtensionConfig: pulumi.decodeOptionalObjectInput(
        map['browserExtensionConfig'],
        ZeroTrustDeviceCustomProfileBrowserExtensionConfig.fromMap,
      ),
      captivePortal: pulumi.decodeOptionalInput(
        map['captivePortal'],
        pulumi.decodeNumber,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableAutoFallback: pulumi.decodeOptionalInput(
        map['disableAutoFallback'],
        pulumi.decodeBool,
      ),
      dnsSearchSuffixes: pulumi.decodeOptionalInput(
        map['dnsSearchSuffixes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceCustomProfileDnsSearchSuffix.fromMap,
        ),
      ),
      enableDeviceCredentialAuthentication: pulumi.decodeOptionalInput(
        map['enableDeviceCredentialAuthentication'],
        pulumi.decodeBool,
      ),
      enableNetbt: pulumi.decodeOptionalInput(
        map['enableNetbt'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      excludeOfficeIps: pulumi.decodeOptionalInput(
        map['excludeOfficeIps'],
        pulumi.decodeBool,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceCustomProfileExclude.fromMap,
        ),
      ),
      globalAcceleration: pulumi.decodeOptionalObjectInput(
        map['globalAcceleration'],
        ZeroTrustDeviceCustomProfileGlobalAcceleration.fromMap,
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceCustomProfileInclude.fromMap,
        ),
      ),
      lanAllowMinutes: pulumi.decodeOptionalInput(
        map['lanAllowMinutes'],
        pulumi.decodeNumber,
      ),
      lanAllowSubnetSize: pulumi.decodeOptionalInput(
        map['lanAllowSubnetSize'],
        pulumi.decodeNumber,
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptionalInput(
        map['precedence'],
        pulumi.decodeNumber,
      ),
      profileType: pulumi.decodeOptionalInput(
        map['profileType'],
        pulumi.decodeString,
      ),
      registerInterfaceIpWithDns: pulumi.decodeOptionalInput(
        map['registerInterfaceIpWithDns'],
        pulumi.decodeBool,
      ),
      sccmVpnBoundarySupport: pulumi.decodeOptionalInput(
        map['sccmVpnBoundarySupport'],
        pulumi.decodeBool,
      ),
      serviceModeV2: pulumi.decodeOptionalObjectInput(
        map['serviceModeV2'],
        ZeroTrustDeviceCustomProfileServiceModeV2.fromMap,
      ),
      speedTestSettings: pulumi.decodeOptionalInput(
        map['speedTestSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      switchLocked: pulumi.decodeOptionalInput(
        map['switchLocked'],
        pulumi.decodeBool,
      ),
      tunnelProtocol: pulumi.decodeOptionalInput(
        map['tunnelProtocol'],
        pulumi.decodeString,
      ),
      uninstallProtection: pulumi.decodeOptionalInput(
        map['uninstallProtection'],
        pulumi.decodeBool,
      ),
      virtualNetworks: pulumi.decodeOptionalObjectInput(
        map['virtualNetworks'],
        ZeroTrustDeviceCustomProfileVirtualNetworks.fromMap,
      ),
    );
  }
}
