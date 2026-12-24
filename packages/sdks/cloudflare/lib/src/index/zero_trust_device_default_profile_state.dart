// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_default_profile_dns_search_suffix.dart';
import 'zero_trust_device_default_profile_exclude.dart';
import 'zero_trust_device_default_profile_fallback_domain.dart';
import 'zero_trust_device_default_profile_global_acceleration.dart';
import 'zero_trust_device_default_profile_include.dart';
import 'zero_trust_device_default_profile_service_mode_v2.dart';
import 'zero_trust_device_default_profile_virtual_networks.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceDefaultProfile resources.
class const ZeroTrustDeviceDefaultProfileState({
  final pulumi.Input<String?>? accountId,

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

  /// Turn on the captive portal after the specified amount of time.
  final pulumi.Input<double?>? captivePortal,

  /// Whether the policy will be applied to matching devices.
  final pulumi.Input<bool?>? default_,

  /// A description of the profile. Set to null to unset.
  final pulumi.Input<String?>? description,

  /// If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  final pulumi.Input<bool?>? disableAutoFallback,

  /// List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  final pulumi.Input<List<ZeroTrustDeviceDefaultProfileDnsSearchSuffix>?>?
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
  final pulumi.Input<List<ZeroTrustDeviceDefaultProfileExclude>?>? excludes,
  final pulumi.Input<List<ZeroTrustDeviceDefaultProfileFallbackDomain>?>?
  fallbackDomains,
  final pulumi.Input<String?>? gatewayUniqueId,

  /// Global Acceleration settings for China. When configured, WARP clients connect to the Global Accelerator addresses instead of the default ones. Please contact your account representative to enable this feature on your account. See https://developers.cloudflare.com/china-network/concepts/global-acceleration/.
  final pulumi.Input<ZeroTrustDeviceDefaultProfileGlobalAcceleration?>?
  globalAcceleration,

  /// List of routes included in the WARP client's tunnel. Both 'exclude' and 'include' cannot be set in the same request.
  final pulumi.Input<List<ZeroTrustDeviceDefaultProfileInclude>?>? includes,

  /// The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Set to null to unset.
  final pulumi.Input<double?>? lanAllowMinutes,

  /// The size of the subnet for the local access network. Set to null to unset.
  final pulumi.Input<double?>? lanAllowSubnetSize,
  final pulumi.Input<String?>? policyId,

  /// The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// Available values: "warp", "browserExtension".
  final pulumi.Input<String?>? profileType,

  /// Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  final pulumi.Input<bool?>? registerInterfaceIpWithDns,

  /// Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  final pulumi.Input<bool?>? sccmVpnBoundarySupport,
  final pulumi.Input<ZeroTrustDeviceDefaultProfileServiceModeV2?>?
  serviceModeV2,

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

  /// Virtual network access settings for the device. Both `allowed` and `default` are required when configuring `virtualNetworks` for the first time; either may be omitted when updating an existing configuration.
  final pulumi.Input<ZeroTrustDeviceDefaultProfileVirtualNetworks?>?
  virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowModeSwitch': ?allowModeSwitch,
      'allowUpdates': ?allowUpdates,
      'allowedToLeave': ?allowedToLeave,
      'alwaysExcludes': ?alwaysExcludes,
      'alwaysIncludes': ?alwaysIncludes,
      'autoConnect': ?autoConnect,
      'captivePortal': ?captivePortal,
      'default': ?default_,
      'description': ?description,
      'disableAutoFallback': ?disableAutoFallback,
      'dnsSearchSuffixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceDefaultProfileDnsSearchSuffix>,
            List<Map<String, dynamic>>
          >(
            dnsSearchSuffixes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDefaultProfileDnsSearchSuffix,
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
            List<ZeroTrustDeviceDefaultProfileExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDefaultProfileExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fallbackDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceDefaultProfileFallbackDomain>,
            List<Map<String, dynamic>>
          >(
            fallbackDomains,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDefaultProfileFallbackDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayUniqueId': ?gatewayUniqueId,
      'globalAcceleration':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceDefaultProfileGlobalAcceleration,
            Map<String, dynamic>
          >(globalAcceleration, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceDefaultProfileInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDefaultProfileInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lanAllowMinutes': ?lanAllowMinutes,
      'lanAllowSubnetSize': ?lanAllowSubnetSize,
      'policyId': ?policyId,
      'profileType': ?profileType,
      'registerInterfaceIpWithDns': ?registerInterfaceIpWithDns,
      'sccmVpnBoundarySupport': ?sccmVpnBoundarySupport,
      'serviceModeV2':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceDefaultProfileServiceModeV2,
            Map<String, dynamic>
          >(serviceModeV2, (value) => value.toMap()),
      'speedTestSettings': ?speedTestSettings,
      'supportUrl': ?supportUrl,
      'switchLocked': ?switchLocked,
      'tunnelProtocol': ?tunnelProtocol,
      'uninstallProtection': ?uninstallProtection,
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceDefaultProfileVirtualNetworks,
            Map<String, dynamic>
          >(virtualNetworks, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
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
      captivePortal: pulumi.decodeOptionalInput(
        map['captivePortal'],
        pulumi.decodeNumber,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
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
          ZeroTrustDeviceDefaultProfileDnsSearchSuffix.fromMap,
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
          ZeroTrustDeviceDefaultProfileExclude.fromMap,
        ),
      ),
      fallbackDomains: pulumi.decodeOptionalInput(
        map['fallbackDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDefaultProfileFallbackDomain.fromMap,
        ),
      ),
      gatewayUniqueId: pulumi.decodeOptionalInput(
        map['gatewayUniqueId'],
        pulumi.decodeString,
      ),
      globalAcceleration: pulumi.decodeOptionalObjectInput(
        map['globalAcceleration'],
        ZeroTrustDeviceDefaultProfileGlobalAcceleration.fromMap,
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDefaultProfileInclude.fromMap,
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
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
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
        ZeroTrustDeviceDefaultProfileServiceModeV2.fromMap,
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
        ZeroTrustDeviceDefaultProfileVirtualNetworks.fromMap,
      ),
    );
  }
}
