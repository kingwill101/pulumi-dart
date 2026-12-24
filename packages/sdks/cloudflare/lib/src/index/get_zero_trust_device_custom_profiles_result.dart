// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_custom_profiles_result_browser_extension_config.dart';
import 'get_zero_trust_device_custom_profiles_result_dns_search_suffix.dart';
import 'get_zero_trust_device_custom_profiles_result_exclude.dart';
import 'get_zero_trust_device_custom_profiles_result_fallback_domain.dart';
import 'get_zero_trust_device_custom_profiles_result_include.dart';
import 'get_zero_trust_device_custom_profiles_result_service_mode_v2.dart';
import 'get_zero_trust_device_custom_profiles_result_target_test.dart';
import 'get_zero_trust_device_custom_profiles_result_virtual_networks.dart';

class const GetZeroTrustDeviceCustomProfilesResult({
  /// Whether to allow the user to switch WARP between modes.
  required final pulumi.Input<bool> allowModeSwitch,

  /// Whether to receive update notifications when a new version of the client is available.
  required final pulumi.Input<bool> allowUpdates,

  /// Whether to allow devices to leave the organization.
  required final pulumi.Input<bool> allowedToLeave,

  /// The amount of time in seconds to reconnect after having been disabled.
  required final pulumi.Input<double> autoConnect,

  /// Browser extension proxy settings. Required when profile*type is browser*extension and invalid for WARP profiles.
  required final pulumi.Input<
    GetZeroTrustDeviceCustomProfilesResultBrowserExtensionConfig
  >
  browserExtensionConfig,

  /// Turn on the captive portal after the specified amount of time.
  required final pulumi.Input<double> captivePortal,

  /// Whether the policy is the account default. WARP group profiles cannot set this field.
  required final pulumi.Input<bool> default_,

  /// A description of the profile.
  required final pulumi.Input<String> description,

  /// If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  required final pulumi.Input<bool> disableAutoFallback,

  /// List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  required final pulumi.Input<
    List<GetZeroTrustDeviceCustomProfilesResultDnsSearchSuffix>
  >
  dnsSearchSuffixes,

  /// Determines whether the WARP client can silently reauthenticate the user with device credentials (Microsoft Entra) instead of prompting for browser-based reauthentication.
  required final pulumi.Input<bool> enableDeviceCredentialAuthentication,

  /// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel interface. (Windows only). NetBT is disabled by default for security reasons.
  required final pulumi.Input<bool> enableNetbt,

  /// Whether the policy will be applied to matching devices.
  required final pulumi.Input<bool> enabled,

  /// Whether to add Microsoft IPs to Split Tunnel exclusions.
  required final pulumi.Input<bool> excludeOfficeIps,

  /// List of routes excluded in the WARP client's tunnel.
  required final pulumi.Input<
    List<GetZeroTrustDeviceCustomProfilesResultExclude>
  >
  excludes,
  required final pulumi.Input<
    List<GetZeroTrustDeviceCustomProfilesResultFallbackDomain>
  >
  fallbackDomains,
  required final pulumi.Input<String> gatewayUniqueId,
  required final pulumi.Input<String> id,

  /// List of routes included in the WARP client's tunnel.
  required final pulumi.Input<
    List<GetZeroTrustDeviceCustomProfilesResultInclude>
  >
  includes,

  /// The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Note that this field is omitted from the response if null or unset.
  required final pulumi.Input<double> lanAllowMinutes,

  /// The size of the subnet for the local access network. Note that this field is omitted from the response if null or unset.
  required final pulumi.Input<double> lanAllowSubnetSize,

  /// The wirefilter expression to match devices. Available values: "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.service*token*uuid", "identity.saml_attributes", "network", "os.name", "os.version", "device.tags".
  required final pulumi.Input<String> match,

  /// The name of the device settings profile.
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> policyId,

  /// The precedence of the policy. Lower values indicate higher precedence. Policies will be evaluated in ascending order of this field.
  required final pulumi.Input<double> precedence,

  /// The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// Available values: "warp", "browserExtension".
  required final pulumi.Input<String> profileType,

  /// Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  required final pulumi.Input<bool> registerInterfaceIpWithDns,

  /// Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  required final pulumi.Input<bool> sccmVpnBoundarySupport,
  required final pulumi.Input<
    GetZeroTrustDeviceCustomProfilesResultServiceModeV2
  >
  serviceModeV2,

  /// The URL to launch when the Send Feedback button is clicked.
  required final pulumi.Input<String> supportUrl,

  /// Whether to allow the user to turn off the WARP switch and disconnect the client.
  required final pulumi.Input<bool> switchLocked,
  required final pulumi.Input<
    List<GetZeroTrustDeviceCustomProfilesResultTargetTest>
  >
  targetTests,

  /// Determines which tunnel protocol to use.
  required final pulumi.Input<String> tunnelProtocol,

  /// Determines whether uninstalling the WARP client requires an override code. (Windows only).
  required final pulumi.Input<bool> uninstallProtection,

  /// Virtual network access settings for the device.
  required final pulumi.Input<
    GetZeroTrustDeviceCustomProfilesResultVirtualNetworks
  >
  virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowModeSwitch': allowModeSwitch,
      'allowUpdates': allowUpdates,
      'allowedToLeave': allowedToLeave,
      'autoConnect': autoConnect,
      'browserExtensionConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustDeviceCustomProfilesResultBrowserExtensionConfig,
            Map<String, dynamic>
          >(browserExtensionConfig, (value) => value.toMap()),
      'captivePortal': captivePortal,
      'default': default_,
      'description': description,
      'disableAutoFallback': disableAutoFallback,
      'dnsSearchSuffixes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceCustomProfilesResultDnsSearchSuffix>,
            List<Map<String, dynamic>>
          >(
            dnsSearchSuffixes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceCustomProfilesResultDnsSearchSuffix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableDeviceCredentialAuthentication':
          enableDeviceCredentialAuthentication,
      'enableNetbt': enableNetbt,
      'enabled': enabled,
      'excludeOfficeIps': excludeOfficeIps,
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceCustomProfilesResultExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceCustomProfilesResultExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fallbackDomains':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceCustomProfilesResultFallbackDomain>,
            List<Map<String, dynamic>>
          >(
            fallbackDomains,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceCustomProfilesResultFallbackDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayUniqueId': gatewayUniqueId,
      'id': id,
      'includes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceCustomProfilesResultInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceCustomProfilesResultInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lanAllowMinutes': lanAllowMinutes,
      'lanAllowSubnetSize': lanAllowSubnetSize,
      'match': match,
      'name': name,
      'policyId': policyId,
      'precedence': precedence,
      'profileType': profileType,
      'registerInterfaceIpWithDns': registerInterfaceIpWithDns,
      'sccmVpnBoundarySupport': sccmVpnBoundarySupport,
      'serviceModeV2':
          pulumi.Input.mapInputValue<
            GetZeroTrustDeviceCustomProfilesResultServiceModeV2,
            Map<String, dynamic>
          >(serviceModeV2, (value) => value.toMap()),
      'supportUrl': supportUrl,
      'switchLocked': switchLocked,
      'targetTests':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceCustomProfilesResultTargetTest>,
            List<Map<String, dynamic>>
          >(
            targetTests,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceCustomProfilesResultTargetTest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tunnelProtocol': tunnelProtocol,
      'uninstallProtection': uninstallProtection,
      'virtualNetworks':
          pulumi.Input.mapInputValue<
            GetZeroTrustDeviceCustomProfilesResultVirtualNetworks,
            Map<String, dynamic>
          >(virtualNetworks, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowModeSwitch: pulumi.decodeInput(
        map['allowModeSwitch'],
        pulumi.decodeBool,
      ),
      allowUpdates: pulumi.decodeInput(map['allowUpdates'], pulumi.decodeBool),
      allowedToLeave: pulumi.decodeInput(
        map['allowedToLeave'],
        pulumi.decodeBool,
      ),
      autoConnect: pulumi.decodeInput(map['autoConnect'], pulumi.decodeNumber),
      browserExtensionConfig: pulumi.decodeObjectInput(
        map['browserExtensionConfig'],
        GetZeroTrustDeviceCustomProfilesResultBrowserExtensionConfig.fromMap,
      ),
      captivePortal: pulumi.decodeInput(
        map['captivePortal'],
        pulumi.decodeNumber,
      ),
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disableAutoFallback: pulumi.decodeInput(
        map['disableAutoFallback'],
        pulumi.decodeBool,
      ),
      dnsSearchSuffixes: pulumi.decodeInput(
        map['dnsSearchSuffixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResultDnsSearchSuffix.fromMap,
        ),
      ),
      enableDeviceCredentialAuthentication: pulumi.decodeInput(
        map['enableDeviceCredentialAuthentication'],
        pulumi.decodeBool,
      ),
      enableNetbt: pulumi.decodeInput(map['enableNetbt'], pulumi.decodeBool),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      excludeOfficeIps: pulumi.decodeInput(
        map['excludeOfficeIps'],
        pulumi.decodeBool,
      ),
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResultExclude.fromMap,
        ),
      ),
      fallbackDomains: pulumi.decodeInput(
        map['fallbackDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResultFallbackDomain.fromMap,
        ),
      ),
      gatewayUniqueId: pulumi.decodeInput(
        map['gatewayUniqueId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResultInclude.fromMap,
        ),
      ),
      lanAllowMinutes: pulumi.decodeInput(
        map['lanAllowMinutes'],
        pulumi.decodeNumber,
      ),
      lanAllowSubnetSize: pulumi.decodeInput(
        map['lanAllowSubnetSize'],
        pulumi.decodeNumber,
      ),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeNumber),
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
      registerInterfaceIpWithDns: pulumi.decodeInput(
        map['registerInterfaceIpWithDns'],
        pulumi.decodeBool,
      ),
      sccmVpnBoundarySupport: pulumi.decodeInput(
        map['sccmVpnBoundarySupport'],
        pulumi.decodeBool,
      ),
      serviceModeV2: pulumi.decodeObjectInput(
        map['serviceModeV2'],
        GetZeroTrustDeviceCustomProfilesResultServiceModeV2.fromMap,
      ),
      supportUrl: pulumi.decodeInput(map['supportUrl'], pulumi.decodeString),
      switchLocked: pulumi.decodeInput(map['switchLocked'], pulumi.decodeBool),
      targetTests: pulumi.decodeInput(
        map['targetTests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResultTargetTest.fromMap,
        ),
      ),
      tunnelProtocol: pulumi.decodeInput(
        map['tunnelProtocol'],
        pulumi.decodeString,
      ),
      uninstallProtection: pulumi.decodeInput(
        map['uninstallProtection'],
        pulumi.decodeBool,
      ),
      virtualNetworks: pulumi.decodeObjectInput(
        map['virtualNetworks'],
        GetZeroTrustDeviceCustomProfilesResultVirtualNetworks.fromMap,
      ),
    );
  }
}
