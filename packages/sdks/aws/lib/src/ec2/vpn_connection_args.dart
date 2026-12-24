// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_connection_tunnel1_log_options.dart';
import 'vpn_connection_tunnel2_log_options.dart';

/// {@template pulumi_ec2_vpn_connection_vpn_connection_args_doc}
/// The set of arguments for VpnConnection.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpn_connection_vpn_connection_args_doc}
class const VpnConnectionArgs({
  /// ID of the customer gateway.
  required final pulumi.Input<String> customerGatewayId,

  /// Whether to enable acceleration for the VPN connection. Supports only EC2 Transit Gateway.
  final pulumi.Input<bool?>? enableAcceleration,

  /// IPv4 CIDR on the customer gateway (on-premises) side of the VPN connection.
  final pulumi.Input<String?>? localIpv4NetworkCidr,

  /// IPv6 CIDR on the customer gateway (on-premises) side of the VPN connection.
  final pulumi.Input<String?>? localIpv6NetworkCidr,

  /// Type of VPN endpoint, either a public Site-to-Site VPN or a private Site-to-Site VPN over AWS Direct Connect. Valid values are `PublicIpv4 | PrivateIpv4`.
  final pulumi.Input<String?>? outsideIpAddressType,

  /// Storage mode for the pre-shared key (PSK). Valid values are `Standard` (stored in the Site-to-Site VPN service) or `SecretsManager` (stored in AWS Secrets Manager).
  final pulumi.Input<String?>? presharedKeyStorage,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IPv4 CIDR on the AWS side of the VPN connection.
  final pulumi.Input<String?>? remoteIpv4NetworkCidr,

  /// IPv6 CIDR on the AWS side of the VPN connection.
  final pulumi.Input<String?>? remoteIpv6NetworkCidr,

  /// Whether the VPN connection uses static routes exclusively. Static routes must be used for devices that don't support BGP.
  final pulumi.Input<bool?>? staticRoutesOnly,

  /// Tags to apply to the connection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,

  /// Attachment ID of the Transit Gateway attachment to Direct Connect Gateway. Required when `outsideIpAddressType` is set to `PrivateIpv4`. The ID is obtained through a data source only.
  final pulumi.Input<String?>? transportTransitGatewayAttachmentId,

  /// Action to take after DPD timeout occurs for the first VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  final pulumi.Input<String?>? tunnel1DpdTimeoutAction,

  /// Number of seconds after which a DPD timeout occurs for the first VPN tunnel. Valid value is equal or higher than `30`.
  final pulumi.Input<int?>? tunnel1DpdTimeoutSeconds,

  /// Whether to enable the tunnel endpoint lifecycle control feature for the first VPN tunnel. Valid values are `true | false`.
  final pulumi.Input<bool?>? tunnel1EnableTunnelLifecycleControl,

  /// IKE versions that are permitted for the first VPN tunnel. Valid values are `ikev1 | ikev2`.
  final pulumi.Input<List<String>?>? tunnel1IkeVersions,

  /// CIDR block of the inside IP addresses for the first VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  final pulumi.Input<String?>? tunnel1InsideCidr,

  /// Range of inside IPv6 addresses for the first VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  final pulumi.Input<String?>? tunnel1InsideIpv6Cidr,

  /// Options for logging VPN tunnel activity. See `tunnel1LogOptions` below for more details.
  final pulumi.Input<VpnConnectionTunnel1LogOptions?>? tunnel1LogOptions,

  /// List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel1Phase1DhGroupNumbers,

  /// List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel1Phase1EncryptionAlgorithms,

  /// One or more integrity algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel1Phase1IntegrityAlgorithms,

  /// Lifetime for phase 1 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  final pulumi.Input<int?>? tunnel1Phase1LifetimeSeconds,

  /// List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel1Phase2DhGroupNumbers,

  /// List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel1Phase2EncryptionAlgorithms,

  /// List of one or more integrity algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel1Phase2IntegrityAlgorithms,

  /// Lifetime for phase 2 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  final pulumi.Input<int?>? tunnel1Phase2LifetimeSeconds,

  /// Preshared key of the first VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  final pulumi.Input<String?>? tunnel1PresharedKey,

  /// Percentage of the rekey window for the first VPN tunnel (determined by `tunnel1RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  final pulumi.Input<int?>? tunnel1RekeyFuzzPercentage,

  /// Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the first VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel1RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel1Phase2LifetimeSeconds`.
  final pulumi.Input<int?>? tunnel1RekeyMarginTimeSeconds,

  /// Number of packets in an IKE replay window for the first VPN tunnel. Valid value is between `64` and `2048`.
  final pulumi.Input<int?>? tunnel1ReplayWindowSize,

  /// Action to take when the establishing the tunnel for the first VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  final pulumi.Input<String?>? tunnel1StartupAction,

  /// Action to take after DPD timeout occurs for the second VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  final pulumi.Input<String?>? tunnel2DpdTimeoutAction,

  /// Number of seconds after which a DPD timeout occurs for the second VPN tunnel. Valid value is equal or higher than `30`.
  final pulumi.Input<int?>? tunnel2DpdTimeoutSeconds,

  /// Whether to enable the tunnel endpoint lifecycle control feature for the second VPN tunnel. Valid values are `true | false`.
  final pulumi.Input<bool?>? tunnel2EnableTunnelLifecycleControl,

  /// IKE versions that are permitted for the second VPN tunnel. Valid values are `ikev1 | ikev2`.
  final pulumi.Input<List<String>?>? tunnel2IkeVersions,

  /// CIDR block of the inside IP addresses for the second VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  final pulumi.Input<String?>? tunnel2InsideCidr,

  /// Range of inside IPv6 addresses for the second VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  final pulumi.Input<String?>? tunnel2InsideIpv6Cidr,

  /// Options for logging VPN tunnel activity. See `tunnel2LogOptions` below for more details.
  final pulumi.Input<VpnConnectionTunnel2LogOptions?>? tunnel2LogOptions,

  /// List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel2Phase1DhGroupNumbers,

  /// List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel2Phase1EncryptionAlgorithms,

  /// One or more integrity algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel2Phase1IntegrityAlgorithms,

  /// Lifetime for phase 1 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  final pulumi.Input<int?>? tunnel2Phase1LifetimeSeconds,

  /// List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel2Phase2DhGroupNumbers,

  /// List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel2Phase2EncryptionAlgorithms,

  /// List of one or more integrity algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel2Phase2IntegrityAlgorithms,

  /// Lifetime for phase 2 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  final pulumi.Input<int?>? tunnel2Phase2LifetimeSeconds,

  /// Preshared key of the second VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  final pulumi.Input<String?>? tunnel2PresharedKey,

  /// Percentage of the rekey window for the second VPN tunnel (determined by `tunnel2RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  final pulumi.Input<int?>? tunnel2RekeyFuzzPercentage,

  /// Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the second VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel2RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel2Phase2LifetimeSeconds`.
  final pulumi.Input<int?>? tunnel2RekeyMarginTimeSeconds,

  /// Number of packets in an IKE replay window for the second VPN tunnel. Valid value is between `64` and `2048`.
  final pulumi.Input<int?>? tunnel2ReplayWindowSize,

  /// Action to take when the establishing the tunnel for the second VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  final pulumi.Input<String?>? tunnel2StartupAction,

  /// Desired bandwidth specification for the VPN tunnel. Valid values are `standard | large`. `standard` supports up to 1.25 Gbps per tunnel, while `large` supports up to 5 Gbps per tunnel. Not supported when `vpnGatewayId` is specified, or `enableAcceleration` is `true`. In-place updates are supported in the regions described in the [AWS documentation](https://docs.aws.amazon.com/vpn/latest/s2svpn/modify-vpn-connection-options.html#modify-vpn-connection-options-tunnel-bandwidth). In regions where modifying tunnel bandwidth is not supported, changing this option requires first deleting the resource and then creating a new one.
  final pulumi.Input<String?>? tunnelBandwidth,

  /// Indicate whether the VPN tunnels process IPv4 or IPv6 traffic. Valid values are `ipv4 | ipv6`. `ipv6` Supports only EC2 Transit Gateway.
  final pulumi.Input<String?>? tunnelInsideIpVersion,

  /// Type of VPN connection. The only type AWS supports at this time is "ipsec.1".
  required final pulumi.Input<String> type,

  /// ID of the VPN concentrator to associate with the VPN connection.
  final pulumi.Input<String?>? vpnConcentratorId,

  /// ID of the Virtual Private Gateway.
  final pulumi.Input<String?>? vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerGatewayId': customerGatewayId,
      'enableAcceleration': ?enableAcceleration,
      'localIpv4NetworkCidr': ?localIpv4NetworkCidr,
      'localIpv6NetworkCidr': ?localIpv6NetworkCidr,
      'outsideIpAddressType': ?outsideIpAddressType,
      'presharedKeyStorage': ?presharedKeyStorage,
      'region': ?region,
      'remoteIpv4NetworkCidr': ?remoteIpv4NetworkCidr,
      'remoteIpv6NetworkCidr': ?remoteIpv6NetworkCidr,
      'staticRoutesOnly': ?staticRoutesOnly,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
      'transportTransitGatewayAttachmentId':
          ?transportTransitGatewayAttachmentId,
      'tunnel1DpdTimeoutAction': ?tunnel1DpdTimeoutAction,
      'tunnel1DpdTimeoutSeconds': ?tunnel1DpdTimeoutSeconds,
      'tunnel1EnableTunnelLifecycleControl':
          ?tunnel1EnableTunnelLifecycleControl,
      'tunnel1IkeVersions': ?tunnel1IkeVersions,
      'tunnel1InsideCidr': ?tunnel1InsideCidr,
      'tunnel1InsideIpv6Cidr': ?tunnel1InsideIpv6Cidr,
      'tunnel1LogOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConnectionTunnel1LogOptions,
            Map<String, dynamic>
          >(tunnel1LogOptions, (value) => value.toMap()),
      'tunnel1Phase1DhGroupNumbers': ?tunnel1Phase1DhGroupNumbers,
      'tunnel1Phase1EncryptionAlgorithms': ?tunnel1Phase1EncryptionAlgorithms,
      'tunnel1Phase1IntegrityAlgorithms': ?tunnel1Phase1IntegrityAlgorithms,
      'tunnel1Phase1LifetimeSeconds': ?tunnel1Phase1LifetimeSeconds,
      'tunnel1Phase2DhGroupNumbers': ?tunnel1Phase2DhGroupNumbers,
      'tunnel1Phase2EncryptionAlgorithms': ?tunnel1Phase2EncryptionAlgorithms,
      'tunnel1Phase2IntegrityAlgorithms': ?tunnel1Phase2IntegrityAlgorithms,
      'tunnel1Phase2LifetimeSeconds': ?tunnel1Phase2LifetimeSeconds,
      'tunnel1PresharedKey': ?tunnel1PresharedKey,
      'tunnel1RekeyFuzzPercentage': ?tunnel1RekeyFuzzPercentage,
      'tunnel1RekeyMarginTimeSeconds': ?tunnel1RekeyMarginTimeSeconds,
      'tunnel1ReplayWindowSize': ?tunnel1ReplayWindowSize,
      'tunnel1StartupAction': ?tunnel1StartupAction,
      'tunnel2DpdTimeoutAction': ?tunnel2DpdTimeoutAction,
      'tunnel2DpdTimeoutSeconds': ?tunnel2DpdTimeoutSeconds,
      'tunnel2EnableTunnelLifecycleControl':
          ?tunnel2EnableTunnelLifecycleControl,
      'tunnel2IkeVersions': ?tunnel2IkeVersions,
      'tunnel2InsideCidr': ?tunnel2InsideCidr,
      'tunnel2InsideIpv6Cidr': ?tunnel2InsideIpv6Cidr,
      'tunnel2LogOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConnectionTunnel2LogOptions,
            Map<String, dynamic>
          >(tunnel2LogOptions, (value) => value.toMap()),
      'tunnel2Phase1DhGroupNumbers': ?tunnel2Phase1DhGroupNumbers,
      'tunnel2Phase1EncryptionAlgorithms': ?tunnel2Phase1EncryptionAlgorithms,
      'tunnel2Phase1IntegrityAlgorithms': ?tunnel2Phase1IntegrityAlgorithms,
      'tunnel2Phase1LifetimeSeconds': ?tunnel2Phase1LifetimeSeconds,
      'tunnel2Phase2DhGroupNumbers': ?tunnel2Phase2DhGroupNumbers,
      'tunnel2Phase2EncryptionAlgorithms': ?tunnel2Phase2EncryptionAlgorithms,
      'tunnel2Phase2IntegrityAlgorithms': ?tunnel2Phase2IntegrityAlgorithms,
      'tunnel2Phase2LifetimeSeconds': ?tunnel2Phase2LifetimeSeconds,
      'tunnel2PresharedKey': ?tunnel2PresharedKey,
      'tunnel2RekeyFuzzPercentage': ?tunnel2RekeyFuzzPercentage,
      'tunnel2RekeyMarginTimeSeconds': ?tunnel2RekeyMarginTimeSeconds,
      'tunnel2ReplayWindowSize': ?tunnel2ReplayWindowSize,
      'tunnel2StartupAction': ?tunnel2StartupAction,
      'tunnelBandwidth': ?tunnelBandwidth,
      'tunnelInsideIpVersion': ?tunnelInsideIpVersion,
      'type': type,
      'vpnConcentratorId': ?vpnConcentratorId,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerGatewayId: pulumi.decodeInput(
        map['customerGatewayId'],
        pulumi.decodeString,
      ),
      enableAcceleration: pulumi.decodeOptionalInput(
        map['enableAcceleration'],
        pulumi.decodeBool,
      ),
      localIpv4NetworkCidr: pulumi.decodeOptionalInput(
        map['localIpv4NetworkCidr'],
        pulumi.decodeString,
      ),
      localIpv6NetworkCidr: pulumi.decodeOptionalInput(
        map['localIpv6NetworkCidr'],
        pulumi.decodeString,
      ),
      outsideIpAddressType: pulumi.decodeOptionalInput(
        map['outsideIpAddressType'],
        pulumi.decodeString,
      ),
      presharedKeyStorage: pulumi.decodeOptionalInput(
        map['presharedKeyStorage'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteIpv4NetworkCidr: pulumi.decodeOptionalInput(
        map['remoteIpv4NetworkCidr'],
        pulumi.decodeString,
      ),
      remoteIpv6NetworkCidr: pulumi.decodeOptionalInput(
        map['remoteIpv6NetworkCidr'],
        pulumi.decodeString,
      ),
      staticRoutesOnly: pulumi.decodeOptionalInput(
        map['staticRoutesOnly'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transportTransitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transportTransitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      tunnel1DpdTimeoutAction: pulumi.decodeOptionalInput(
        map['tunnel1DpdTimeoutAction'],
        pulumi.decodeString,
      ),
      tunnel1DpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tunnel1DpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      tunnel1EnableTunnelLifecycleControl: pulumi.decodeOptionalInput(
        map['tunnel1EnableTunnelLifecycleControl'],
        pulumi.decodeBool,
      ),
      tunnel1IkeVersions: pulumi.decodeOptionalInput(
        map['tunnel1IkeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel1InsideCidr: pulumi.decodeOptionalInput(
        map['tunnel1InsideCidr'],
        pulumi.decodeString,
      ),
      tunnel1InsideIpv6Cidr: pulumi.decodeOptionalInput(
        map['tunnel1InsideIpv6Cidr'],
        pulumi.decodeString,
      ),
      tunnel1LogOptions: pulumi.decodeOptionalObjectInput(
        map['tunnel1LogOptions'],
        VpnConnectionTunnel1LogOptions.fromMap,
      ),
      tunnel1Phase1DhGroupNumbers: pulumi.decodeOptionalInput(
        map['tunnel1Phase1DhGroupNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tunnel1Phase1EncryptionAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel1Phase1EncryptionAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel1Phase1IntegrityAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel1Phase1IntegrityAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel1Phase1LifetimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel1Phase1LifetimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel1Phase2DhGroupNumbers: pulumi.decodeOptionalInput(
        map['tunnel1Phase2DhGroupNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tunnel1Phase2EncryptionAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel1Phase2EncryptionAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel1Phase2IntegrityAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel1Phase2IntegrityAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel1Phase2LifetimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel1Phase2LifetimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel1PresharedKey: pulumi.decodeOptionalInput(
        map['tunnel1PresharedKey'],
        pulumi.decodeString,
      ),
      tunnel1RekeyFuzzPercentage: pulumi.decodeOptionalInput(
        map['tunnel1RekeyFuzzPercentage'],
        pulumi.decodeInt,
      ),
      tunnel1RekeyMarginTimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel1RekeyMarginTimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel1ReplayWindowSize: pulumi.decodeOptionalInput(
        map['tunnel1ReplayWindowSize'],
        pulumi.decodeInt,
      ),
      tunnel1StartupAction: pulumi.decodeOptionalInput(
        map['tunnel1StartupAction'],
        pulumi.decodeString,
      ),
      tunnel2DpdTimeoutAction: pulumi.decodeOptionalInput(
        map['tunnel2DpdTimeoutAction'],
        pulumi.decodeString,
      ),
      tunnel2DpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tunnel2DpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      tunnel2EnableTunnelLifecycleControl: pulumi.decodeOptionalInput(
        map['tunnel2EnableTunnelLifecycleControl'],
        pulumi.decodeBool,
      ),
      tunnel2IkeVersions: pulumi.decodeOptionalInput(
        map['tunnel2IkeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel2InsideCidr: pulumi.decodeOptionalInput(
        map['tunnel2InsideCidr'],
        pulumi.decodeString,
      ),
      tunnel2InsideIpv6Cidr: pulumi.decodeOptionalInput(
        map['tunnel2InsideIpv6Cidr'],
        pulumi.decodeString,
      ),
      tunnel2LogOptions: pulumi.decodeOptionalObjectInput(
        map['tunnel2LogOptions'],
        VpnConnectionTunnel2LogOptions.fromMap,
      ),
      tunnel2Phase1DhGroupNumbers: pulumi.decodeOptionalInput(
        map['tunnel2Phase1DhGroupNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tunnel2Phase1EncryptionAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel2Phase1EncryptionAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel2Phase1IntegrityAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel2Phase1IntegrityAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel2Phase1LifetimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel2Phase1LifetimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel2Phase2DhGroupNumbers: pulumi.decodeOptionalInput(
        map['tunnel2Phase2DhGroupNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tunnel2Phase2EncryptionAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel2Phase2EncryptionAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel2Phase2IntegrityAlgorithms: pulumi.decodeOptionalInput(
        map['tunnel2Phase2IntegrityAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnel2Phase2LifetimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel2Phase2LifetimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel2PresharedKey: pulumi.decodeOptionalInput(
        map['tunnel2PresharedKey'],
        pulumi.decodeString,
      ),
      tunnel2RekeyFuzzPercentage: pulumi.decodeOptionalInput(
        map['tunnel2RekeyFuzzPercentage'],
        pulumi.decodeInt,
      ),
      tunnel2RekeyMarginTimeSeconds: pulumi.decodeOptionalInput(
        map['tunnel2RekeyMarginTimeSeconds'],
        pulumi.decodeInt,
      ),
      tunnel2ReplayWindowSize: pulumi.decodeOptionalInput(
        map['tunnel2ReplayWindowSize'],
        pulumi.decodeInt,
      ),
      tunnel2StartupAction: pulumi.decodeOptionalInput(
        map['tunnel2StartupAction'],
        pulumi.decodeString,
      ),
      tunnelBandwidth: pulumi.decodeOptionalInput(
        map['tunnelBandwidth'],
        pulumi.decodeString,
      ),
      tunnelInsideIpVersion: pulumi.decodeOptionalInput(
        map['tunnelInsideIpVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vpnConcentratorId: pulumi.decodeOptionalInput(
        map['vpnConcentratorId'],
        pulumi.decodeString,
      ),
      vpnGatewayId: pulumi.decodeOptionalInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
