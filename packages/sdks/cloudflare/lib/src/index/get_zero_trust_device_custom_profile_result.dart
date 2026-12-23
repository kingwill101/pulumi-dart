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
class GetZeroTrustDeviceCustomProfileResult {
  final String? accountId;
  /// Whether to allow the user to switch WARP between modes.
  final bool? allowModeSwitch;
  /// Whether to receive update notifications when a new version of the client is available.
  final bool? allowUpdates;
  /// Whether to allow devices to leave the organization.
  final bool? allowedToLeave;
  /// The amount of time in seconds to reconnect after having been disabled.
  final double? autoConnect;
  /// Browser extension proxy settings. Required when profile*type is browser*extension and invalid for WARP profiles.
  final GetZeroTrustDeviceCustomProfileBrowserExtensionConfig? browserExtensionConfig;
  /// Turn on the captive portal after the specified amount of time.
  final double? captivePortal;
  /// Whether the policy is the account default. WARP group profiles cannot set this field.
  final bool? default_;
  /// A description of the profile.
  final String? description;
  /// If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  final bool? disableAutoFallback;
  /// List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  final List<GetZeroTrustDeviceCustomProfileDnsSearchSuffix>? dnsSearchSuffixes;
  /// Determines whether the WARP client can silently reauthenticate the user with device credentials (Microsoft Entra) instead of prompting for browser-based reauthentication.
  final bool? enableDeviceCredentialAuthentication;
  /// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel interface. (Windows only). NetBT is disabled by default for security reasons.
  final bool? enableNetbt;
  /// Whether the policy will be applied to matching devices.
  final bool? enabled;
  /// Whether to add Microsoft IPs to Split Tunnel exclusions.
  final bool? excludeOfficeIps;
  /// List of routes excluded in the WARP client's tunnel.
  final List<GetZeroTrustDeviceCustomProfileExclude>? excludes;
  final List<GetZeroTrustDeviceCustomProfileFallbackDomain>? fallbackDomains;
  final GetZeroTrustDeviceCustomProfileFilter? filter;
  final String? gatewayUniqueId;
  /// The ID of this resource.
  final String? id;
  /// List of routes included in the WARP client's tunnel.
  final List<GetZeroTrustDeviceCustomProfileInclude>? includes;
  /// The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Note that this field is omitted from the response if null or unset.
  final double? lanAllowMinutes;
  /// The size of the subnet for the local access network. Note that this field is omitted from the response if null or unset.
  final double? lanAllowSubnetSize;
  /// The wirefilter expression to match devices. Available values: "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.service*token*uuid", "identity.saml_attributes", "network", "os.name", "os.version", "device.tags".
  final String? match;
  /// The name of the device settings profile.
  final String? name;
  final String? policyId;
  /// The precedence of the policy. Lower values indicate higher precedence. Policies will be evaluated in ascending order of this field.
  final double? precedence;
  /// The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// Available values: "warp", "browserExtension".
  final String? profileType;
  /// Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  final bool? registerInterfaceIpWithDns;
  /// Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  final bool? sccmVpnBoundarySupport;
  final GetZeroTrustDeviceCustomProfileServiceModeV2? serviceModeV2;
  /// The URL to launch when the Send Feedback button is clicked.
  final String? supportUrl;
  /// Whether to allow the user to turn off the WARP switch and disconnect the client.
  final bool? switchLocked;
  final List<GetZeroTrustDeviceCustomProfileTargetTest>? targetTests;
  /// Determines which tunnel protocol to use.
  final String? tunnelProtocol;
  /// Determines whether uninstalling the WARP client requires an override code. (Windows only).
  final bool? uninstallProtection;
  /// Virtual network access settings for the device.
  final GetZeroTrustDeviceCustomProfileVirtualNetworks? virtualNetworks;

  /// Creates a new [GetZeroTrustDeviceCustomProfileResult].
  /// [accountId] Optional.
  /// [allowModeSwitch] Whether to allow the user to switch WARP between modes.
  /// [allowUpdates] Whether to receive update notifications when a new version of the client is available.
  /// [allowedToLeave] Whether to allow devices to leave the organization.
  /// [autoConnect] The amount of time in seconds to reconnect after having been disabled.
  /// [browserExtensionConfig] Browser extension proxy settings. Required when profile*type is browser*extension and invalid for WARP profiles.
  /// [captivePortal] Turn on the captive portal after the specified amount of time.
  /// [default_] Whether the policy is the account default. WARP group profiles cannot set this field.
  /// [description] A description of the profile.
  /// [disableAutoFallback] If the `dnsServer` field of a fallback domain is not present, the client will fall back to a best guess of the default/system DNS resolvers unless this policy option is set to `true`.
  /// [dnsSearchSuffixes] List of DNS search suffixes to apply to clients. Suffixes are evaluated in order. Use an empty array to clear.
  /// [enableDeviceCredentialAuthentication] Determines whether the WARP client can silently reauthenticate the user with device credentials (Microsoft Entra) instead of prompting for browser-based reauthentication.
  /// [enableNetbt] Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel interface. (Windows only). NetBT is disabled by default for security reasons.
  /// [enabled] Whether the policy will be applied to matching devices.
  /// [excludeOfficeIps] Whether to add Microsoft IPs to Split Tunnel exclusions.
  /// [excludes] List of routes excluded in the WARP client's tunnel.
  /// [fallbackDomains] Optional.
  /// [filter] Optional.
  /// [gatewayUniqueId] Optional.
  /// [id] The ID of this resource.
  /// [includes] List of routes included in the WARP client's tunnel.
  /// [lanAllowMinutes] The amount of time in minutes a user is allowed access to their LAN. A value of 0 will allow LAN access until the next WARP reconnection, such as a reboot or a laptop waking from sleep. Note that this field is omitted from the response if null or unset.
  /// [lanAllowSubnetSize] The size of the subnet for the local access network. Note that this field is omitted from the response if null or unset.
  /// [match] The wirefilter expression to match devices. Available values: "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.service*token*uuid", "identity.saml_attributes", "network", "os.name", "os.version", "device.tags".
  /// [name] The name of the device settings profile.
  /// [policyId] Optional.
  /// [precedence] The precedence of the policy. Lower values indicate higher precedence. Policies will be evaluated in ascending order of this field.
  /// [profileType] The client type to which the device settings profile applies. This field is set when the profile is created, cannot be changed, and is ignored on updates.
  /// [registerInterfaceIpWithDns] Determines if the operating system will register WARP's local interface IP with your on-premises DNS server.
  /// [sccmVpnBoundarySupport] Determines whether the WARP client indicates to SCCM that it is inside a VPN boundary. (Windows only).
  /// [serviceModeV2] Optional.
  /// [supportUrl] The URL to launch when the Send Feedback button is clicked.
  /// [switchLocked] Whether to allow the user to turn off the WARP switch and disconnect the client.
  /// [targetTests] Optional.
  /// [tunnelProtocol] Determines which tunnel protocol to use.
  /// [uninstallProtection] Determines whether uninstalling the WARP client requires an override code. (Windows only).
  /// [virtualNetworks] Virtual network access settings for the device.
  const GetZeroTrustDeviceCustomProfileResult({
    this.accountId,
    this.allowModeSwitch,
    this.allowUpdates,
    this.allowedToLeave,
    this.autoConnect,
    this.browserExtensionConfig,
    this.captivePortal,
    this.default_,
    this.description,
    this.disableAutoFallback,
    this.dnsSearchSuffixes,
    this.enableDeviceCredentialAuthentication,
    this.enableNetbt,
    this.enabled,
    this.excludeOfficeIps,
    this.excludes,
    this.fallbackDomains,
    this.filter,
    this.gatewayUniqueId,
    this.id,
    this.includes,
    this.lanAllowMinutes,
    this.lanAllowSubnetSize,
    this.match,
    this.name,
    this.policyId,
    this.precedence,
    this.profileType,
    this.registerInterfaceIpWithDns,
    this.sccmVpnBoundarySupport,
    this.serviceModeV2,
    this.supportUrl,
    this.switchLocked,
    this.targetTests,
    this.tunnelProtocol,
    this.uninstallProtection,
    this.virtualNetworks,
  });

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
      'dnsSearchSuffixes': ?(() { final guardedValue = dnsSearchSuffixes; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetZeroTrustDeviceCustomProfileDnsSearchSuffix, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'enableDeviceCredentialAuthentication': ?enableDeviceCredentialAuthentication,
      'enableNetbt': ?enableNetbt,
      'enabled': ?enabled,
      'excludeOfficeIps': ?excludeOfficeIps,
      'excludes': ?(() { final guardedValue = excludes; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetZeroTrustDeviceCustomProfileExclude, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'fallbackDomains': ?(() { final guardedValue = fallbackDomains; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetZeroTrustDeviceCustomProfileFallbackDomain, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'filter': ?filter?.toMap(),
      'gatewayUniqueId': ?gatewayUniqueId,
      'id': ?id,
      'includes': ?(() { final guardedValue = includes; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetZeroTrustDeviceCustomProfileInclude, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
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
      'targetTests': ?(() { final guardedValue = targetTests; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetZeroTrustDeviceCustomProfileTargetTest, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'tunnelProtocol': ?tunnelProtocol,
      'uninstallProtection': ?uninstallProtection,
      'virtualNetworks': ?virtualNetworks?.toMap(),
    };
  }

  factory GetZeroTrustDeviceCustomProfileResult.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustDeviceCustomProfileResult(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      allowModeSwitch: (() { final guardedValue = map['allowModeSwitch']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      allowUpdates: (() { final guardedValue = map['allowUpdates']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      allowedToLeave: (() { final guardedValue = map['allowedToLeave']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      autoConnect: (() { final guardedValue = map['autoConnect']; if (guardedValue == null) return null; return (guardedValue as num).toDouble(); })(),
      browserExtensionConfig: (() { final guardedValue = map['browserExtensionConfig']; if (guardedValue == null) return null; return GetZeroTrustDeviceCustomProfileBrowserExtensionConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      captivePortal: (() { final guardedValue = map['captivePortal']; if (guardedValue == null) return null; return (guardedValue as num).toDouble(); })(),
      default_: (() { final guardedValue = map['default']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return guardedValue as String; })(),
      disableAutoFallback: (() { final guardedValue = map['disableAutoFallback']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      dnsSearchSuffixes: (() { final guardedValue = map['dnsSearchSuffixes']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetZeroTrustDeviceCustomProfileDnsSearchSuffix>(guardedValue, (value) => GetZeroTrustDeviceCustomProfileDnsSearchSuffix.fromMap((value as Map).cast<String, dynamic>())); })(),
      enableDeviceCredentialAuthentication: (() { final guardedValue = map['enableDeviceCredentialAuthentication']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      enableNetbt: (() { final guardedValue = map['enableNetbt']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      excludeOfficeIps: (() { final guardedValue = map['excludeOfficeIps']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      excludes: (() { final guardedValue = map['excludes']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetZeroTrustDeviceCustomProfileExclude>(guardedValue, (value) => GetZeroTrustDeviceCustomProfileExclude.fromMap((value as Map).cast<String, dynamic>())); })(),
      fallbackDomains: (() { final guardedValue = map['fallbackDomains']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetZeroTrustDeviceCustomProfileFallbackDomain>(guardedValue, (value) => GetZeroTrustDeviceCustomProfileFallbackDomain.fromMap((value as Map).cast<String, dynamic>())); })(),
      filter: (() { final guardedValue = map['filter']; if (guardedValue == null) return null; return GetZeroTrustDeviceCustomProfileFilter.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      gatewayUniqueId: (() { final guardedValue = map['gatewayUniqueId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      includes: (() { final guardedValue = map['includes']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetZeroTrustDeviceCustomProfileInclude>(guardedValue, (value) => GetZeroTrustDeviceCustomProfileInclude.fromMap((value as Map).cast<String, dynamic>())); })(),
      lanAllowMinutes: (() { final guardedValue = map['lanAllowMinutes']; if (guardedValue == null) return null; return (guardedValue as num).toDouble(); })(),
      lanAllowSubnetSize: (() { final guardedValue = map['lanAllowSubnetSize']; if (guardedValue == null) return null; return (guardedValue as num).toDouble(); })(),
      match: (() { final guardedValue = map['match']; if (guardedValue == null) return null; return guardedValue as String; })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      policyId: (() { final guardedValue = map['policyId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      precedence: (() { final guardedValue = map['precedence']; if (guardedValue == null) return null; return (guardedValue as num).toDouble(); })(),
      profileType: (() { final guardedValue = map['profileType']; if (guardedValue == null) return null; return guardedValue as String; })(),
      registerInterfaceIpWithDns: (() { final guardedValue = map['registerInterfaceIpWithDns']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      sccmVpnBoundarySupport: (() { final guardedValue = map['sccmVpnBoundarySupport']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      serviceModeV2: (() { final guardedValue = map['serviceModeV2']; if (guardedValue == null) return null; return GetZeroTrustDeviceCustomProfileServiceModeV2.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      supportUrl: (() { final guardedValue = map['supportUrl']; if (guardedValue == null) return null; return guardedValue as String; })(),
      switchLocked: (() { final guardedValue = map['switchLocked']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      targetTests: (() { final guardedValue = map['targetTests']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetZeroTrustDeviceCustomProfileTargetTest>(guardedValue, (value) => GetZeroTrustDeviceCustomProfileTargetTest.fromMap((value as Map).cast<String, dynamic>())); })(),
      tunnelProtocol: (() { final guardedValue = map['tunnelProtocol']; if (guardedValue == null) return null; return guardedValue as String; })(),
      uninstallProtection: (() { final guardedValue = map['uninstallProtection']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      virtualNetworks: (() { final guardedValue = map['virtualNetworks']; if (guardedValue == null) return null; return GetZeroTrustDeviceCustomProfileVirtualNetworks.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
    );
  }
}
