// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_custom_profile_browser_extension_config.dart';
import 'get_zero_trust_device_custom_profile_dns_search_suffix.dart';
import 'get_zero_trust_device_custom_profile_exclude.dart';
import 'get_zero_trust_device_custom_profile_fallback_domain.dart';
import 'get_zero_trust_device_custom_profile_filter.dart';
import 'get_zero_trust_device_custom_profile_include.dart';
import 'get_zero_trust_device_custom_profile_service_mode_v2.dart';
import 'get_zero_trust_device_custom_profile_target_test.dart';
import 'get_zero_trust_device_custom_profile_virtual_networks.dart';

/// Result data returned by getZeroTrustDeviceCustomProfile.
class const GetZeroTrustDeviceCustomProfileResult({
  final String? accountId,

  /// Whether to allow the user to switch WARP between modes.
  final bool? allowModeSwitch,

  /// Whether to receive update notifications when a new version of the client is available.
  final bool? allowUpdates,

  /// Whether to allow devices to leave the organization.
  final bool? allowedToLeave,

  /// The amount of time in seconds to reconnect after having been disabled.
  final double? autoConnect,

  /// Browser extension proxy settings. Required when profile*type is browser*extension and invalid for WARP profiles.
  final GetZeroTrustDeviceCustomProfileBrowserExtensionConfig?
  browserExtensionConfig,

  /// Turn on the captive portal after the specified amount of time.
  final double? captivePortal,

  /// Whether the policy is the account default. WARP group profiles cannot set this field.
  final bool? default_,

  /// A description of the profile.
  final String? description,

  /// If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  final bool? disableAutoFallback,

  /// List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  final List<GetZeroTrustDeviceCustomProfileDnsSearchSuffix>? dnsSearchSuffixes,

  /// Determines whether the WARP client can silently reauthenticate the user with device credentials (Microsoft Entra) instead of prompting for browser-based reauthentication.
  final bool? enableDeviceCredentialAuthentication,

  /// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel interface. (Windows only). NetBT is disabled by default for security reasons.
  final bool? enableNetbt,

  /// Whether the policy will be applied to matching devices.
  final bool? enabled,

  /// Whether to add Microsoft IPs to Split Tunnel exclusions.
  final bool? excludeOfficeIps,

  /// List of routes excluded in the WARP client's tunnel.
  final List<GetZeroTrustDeviceCustomProfileExclude>? excludes,
  final List<GetZeroTrustDeviceCustomProfileFallbackDomain>? fallbackDomains,
  final GetZeroTrustDeviceCustomProfileFilter? filter,
  final String? gatewayUniqueId,

  /// The ID of this resource.
  final String? id,

  /// List of routes included in the WARP client's tunnel.
  final List<GetZeroTrustDeviceCustomProfileInclude>? includes,

  /// The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Note that this field is omitted from the response if null or unset.
  final double? lanAllowMinutes,

  /// The size of the subnet for the local access network. Note that this field is omitted from the response if null or unset.
  final double? lanAllowSubnetSize,

  /// The wirefilter expression to match devices. Available values: "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.service*token*uuid", "identity.saml_attributes", "network", "os.name", "os.version", "device.tags".
  final String? match,

  /// The name of the device settings profile.
  final String? name,
  final String? policyId,

  /// The precedence of the policy. Lower values indicate higher precedence. Policies will be evaluated in ascending order of this field.
  final double? precedence,

  /// The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// Available values: "warp", "browserExtension".
  final String? profileType,

  /// Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  final bool? registerInterfaceIpWithDns,

  /// Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  final bool? sccmVpnBoundarySupport,
  final GetZeroTrustDeviceCustomProfileServiceModeV2? serviceModeV2,

  /// The URL to launch when the Send Feedback button is clicked.
  final String? supportUrl,

  /// Whether to allow the user to turn off the WARP switch and disconnect the client.
  final bool? switchLocked,
  final List<GetZeroTrustDeviceCustomProfileTargetTest>? targetTests,

  /// Determines which tunnel protocol to use.
  final String? tunnelProtocol,

  /// Determines whether uninstalling the WARP client requires an override code. (Windows only).
  final bool? uninstallProtection,

  /// Virtual network access settings for the device.
  final GetZeroTrustDeviceCustomProfileVirtualNetworks? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowModeSwitch': ?allowModeSwitch,
      'allowUpdates': ?allowUpdates,
      'allowedToLeave': ?allowedToLeave,
      'autoConnect': ?autoConnect,
      'browserExtensionConfig': ?browserExtensionConfig?.toMap(),
      'captivePortal': ?captivePortal,
      'default': ?default_,
      'description': ?description,
      'disableAutoFallback': ?disableAutoFallback,
      'dnsSearchSuffixes': ?switch (dnsSearchSuffixes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfileDnsSearchSuffix,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enableDeviceCredentialAuthentication':
          ?enableDeviceCredentialAuthentication,
      'enableNetbt': ?enableNetbt,
      'enabled': ?enabled,
      'excludeOfficeIps': ?excludeOfficeIps,
      'excludes': ?switch (excludes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfileExclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fallbackDomains': ?switch (fallbackDomains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfileFallbackDomain,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter?.toMap(),
      'gatewayUniqueId': ?gatewayUniqueId,
      'id': ?id,
      'includes': ?switch (includes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfileInclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lanAllowMinutes': ?lanAllowMinutes,
      'lanAllowSubnetSize': ?lanAllowSubnetSize,
      'match': ?match,
      'name': ?name,
      'policyId': ?policyId,
      'precedence': ?precedence,
      'profileType': ?profileType,
      'registerInterfaceIpWithDns': ?registerInterfaceIpWithDns,
      'sccmVpnBoundarySupport': ?sccmVpnBoundarySupport,
      'serviceModeV2': ?serviceModeV2?.toMap(),
      'supportUrl': ?supportUrl,
      'switchLocked': ?switchLocked,
      'targetTests': ?switch (targetTests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfileTargetTest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tunnelProtocol': ?tunnelProtocol,
      'uninstallProtection': ?uninstallProtection,
      'virtualNetworks': ?virtualNetworks?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowModeSwitch: pulumi.decodeOptional(
        map['allowModeSwitch'],
        pulumi.decodeBool,
      ),
      allowUpdates: pulumi.decodeOptional(
        map['allowUpdates'],
        pulumi.decodeBool,
      ),
      allowedToLeave: pulumi.decodeOptional(
        map['allowedToLeave'],
        pulumi.decodeBool,
      ),
      autoConnect: pulumi.decodeOptional(
        map['autoConnect'],
        pulumi.decodeNumber,
      ),
      browserExtensionConfig: pulumi.decodeNullableObject(
        map['browserExtensionConfig'],
        GetZeroTrustDeviceCustomProfileBrowserExtensionConfig.fromMap,
      ),
      captivePortal: pulumi.decodeOptional(
        map['captivePortal'],
        pulumi.decodeNumber,
      ),
      default_: pulumi.decodeOptional(map['default'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableAutoFallback: pulumi.decodeOptional(
        map['disableAutoFallback'],
        pulumi.decodeBool,
      ),
      dnsSearchSuffixes: pulumi.decodeOptional(
        map['dnsSearchSuffixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfileDnsSearchSuffix.fromMap,
        ),
      ),
      enableDeviceCredentialAuthentication: pulumi.decodeOptional(
        map['enableDeviceCredentialAuthentication'],
        pulumi.decodeBool,
      ),
      enableNetbt: pulumi.decodeOptional(map['enableNetbt'], pulumi.decodeBool),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      excludeOfficeIps: pulumi.decodeOptional(
        map['excludeOfficeIps'],
        pulumi.decodeBool,
      ),
      excludes: pulumi.decodeOptional(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfileExclude.fromMap,
        ),
      ),
      fallbackDomains: pulumi.decodeOptional(
        map['fallbackDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfileFallbackDomain.fromMap,
        ),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustDeviceCustomProfileFilter.fromMap,
      ),
      gatewayUniqueId: pulumi.decodeOptional(
        map['gatewayUniqueId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includes: pulumi.decodeOptional(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfileInclude.fromMap,
        ),
      ),
      lanAllowMinutes: pulumi.decodeOptional(
        map['lanAllowMinutes'],
        pulumi.decodeNumber,
      ),
      lanAllowSubnetSize: pulumi.decodeOptional(
        map['lanAllowSubnetSize'],
        pulumi.decodeNumber,
      ),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      precedence: pulumi.decodeOptional(map['precedence'], pulumi.decodeNumber),
      profileType: pulumi.decodeOptional(
        map['profileType'],
        pulumi.decodeString,
      ),
      registerInterfaceIpWithDns: pulumi.decodeOptional(
        map['registerInterfaceIpWithDns'],
        pulumi.decodeBool,
      ),
      sccmVpnBoundarySupport: pulumi.decodeOptional(
        map['sccmVpnBoundarySupport'],
        pulumi.decodeBool,
      ),
      serviceModeV2: pulumi.decodeNullableObject(
        map['serviceModeV2'],
        GetZeroTrustDeviceCustomProfileServiceModeV2.fromMap,
      ),
      supportUrl: pulumi.decodeOptional(map['supportUrl'], pulumi.decodeString),
      switchLocked: pulumi.decodeOptional(
        map['switchLocked'],
        pulumi.decodeBool,
      ),
      targetTests: pulumi.decodeOptional(
        map['targetTests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfileTargetTest.fromMap,
        ),
      ),
      tunnelProtocol: pulumi.decodeOptional(
        map['tunnelProtocol'],
        pulumi.decodeString,
      ),
      uninstallProtection: pulumi.decodeOptional(
        map['uninstallProtection'],
        pulumi.decodeBool,
      ),
      virtualNetworks: pulumi.decodeNullableObject(
        map['virtualNetworks'],
        GetZeroTrustDeviceCustomProfileVirtualNetworks.fromMap,
      ),
    );
  }
}
