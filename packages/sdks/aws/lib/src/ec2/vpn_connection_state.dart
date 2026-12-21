// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'vpn_connection_route.dart';
import 'vpn_connection_tunnel1_log_options.dart';
import 'vpn_connection_tunnel2_log_options.dart';
import 'vpn_connection_vgw_telemetry.dart';

/// Input properties used for looking up and filtering VpnConnection resources.
class VpnConnectionState {
  /// ARN of the VPN Connection.
  final pulumi.Input<String?>? arn;
  /// ARN of the core network.
  final pulumi.Input<String?>? coreNetworkArn;
  /// ARN of the core network attachment.
  final pulumi.Input<String?>? coreNetworkAttachmentArn;
  /// Configuration information for the VPN connection's customer gateway (in the native XML format).
  final pulumi.Input<String?>? customerGatewayConfiguration;
  /// ID of the customer gateway.
  final pulumi.Input<String?>? customerGatewayId;
  /// Whether to enable acceleration for the VPN connection. Supports only EC2 Transit Gateway.
  final pulumi.Input<bool?>? enableAcceleration;
  /// IPv4 CIDR on the customer gateway (on-premises) side of the VPN connection.
  final pulumi.Input<String?>? localIpv4NetworkCidr;
  /// IPv6 CIDR on the customer gateway (on-premises) side of the VPN connection.
  final pulumi.Input<String?>? localIpv6NetworkCidr;
  /// Type of VPN endpoint, either a public Site-to-Site VPN or a private Site-to-Site VPN over AWS Direct Connect. Valid values are `PublicIpv4 | PrivateIpv4`.
  final pulumi.Input<String?>? outsideIpAddressType;
  /// ARN of the Secrets Manager secret storing the pre-shared key(s) for the VPN connection. Note that even if it returns a valid Secrets Manager ARN, the pre-shared key(s) will not be stored in Secrets Manager unless the `presharedKeyStorage` argument is set to `SecretsManager`.
  final pulumi.Input<String?>? presharedKeyArn;
  /// Storage mode for the pre-shared key (PSK). Valid values are `Standard` (stored in the Site-to-Site VPN service) or `SecretsManager` (stored in AWS Secrets Manager).
  final pulumi.Input<String?>? presharedKeyStorage;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// IPv4 CIDR on the AWS side of the VPN connection.
  final pulumi.Input<String?>? remoteIpv4NetworkCidr;
  /// IPv6 CIDR on the AWS side of the VPN connection.
  final pulumi.Input<String?>? remoteIpv6NetworkCidr;
  /// Static routes associated with the VPN connection. Detailed below.
  final pulumi.Input<List<VpnConnectionRoute>?>? routes;
  /// Whether the VPN connection uses static routes exclusively. Static routes must be used for devices that don't support BGP.
  final pulumi.Input<bool?>? staticRoutesOnly;
  /// Tags to apply to the connection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  /// When associated with an EC2 Transit Gateway (`transitGatewayId` argument), the attachment ID. See also the `aws.ec2.Tag` resource for tagging the EC2 Transit Gateway VPN Attachment.
  final pulumi.Input<String?>? transitGatewayAttachmentId;
  /// ID of the EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId;
  /// Attachment ID of the Transit Gateway attachment to Direct Connect Gateway. Required when `outsideIpAddressType` is set to `PrivateIpv4`. The ID is obtained through a data source only.
  final pulumi.Input<String?>? transportTransitGatewayAttachmentId;
  /// Public IP address of the first VPN tunnel.
  final pulumi.Input<String?>? tunnel1Address;
  /// BGP ASN number of the first VPN tunnel.
  final pulumi.Input<String?>? tunnel1BgpAsn;
  /// BGP holdtime of the first VPN tunnel.
  final pulumi.Input<int?>? tunnel1BgpHoldtime;
  /// RFC 6890 link-local address of the first VPN tunnel (Customer Gateway Side).
  final pulumi.Input<String?>? tunnel1CgwInsideAddress;
  /// Action to take after DPD timeout occurs for the first VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  final pulumi.Input<String?>? tunnel1DpdTimeoutAction;
  /// Number of seconds after which a DPD timeout occurs for the first VPN tunnel. Valid value is equal or higher than `30`.
  final pulumi.Input<int?>? tunnel1DpdTimeoutSeconds;
  /// Whether to enable the tunnel endpoint lifecycle control feature for the first VPN tunnel. Valid values are `true | false`.
  final pulumi.Input<bool?>? tunnel1EnableTunnelLifecycleControl;
  /// IKE versions that are permitted for the first VPN tunnel. Valid values are `ikev1 | ikev2`.
  final pulumi.Input<List<String>?>? tunnel1IkeVersions;
  /// CIDR block of the inside IP addresses for the first VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  final pulumi.Input<String?>? tunnel1InsideCidr;
  /// Range of inside IPv6 addresses for the first VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  final pulumi.Input<String?>? tunnel1InsideIpv6Cidr;
  /// Options for logging VPN tunnel activity. See `tunnel1LogOptions` below for more details.
  final pulumi.Input<VpnConnectionTunnel1LogOptions?>? tunnel1LogOptions;
  /// List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel1Phase1DhGroupNumbers;
  /// List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel1Phase1EncryptionAlgorithms;
  /// One or more integrity algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel1Phase1IntegrityAlgorithms;
  /// Lifetime for phase 1 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  final pulumi.Input<int?>? tunnel1Phase1LifetimeSeconds;
  /// List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel1Phase2DhGroupNumbers;
  /// List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel1Phase2EncryptionAlgorithms;
  /// List of one or more integrity algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel1Phase2IntegrityAlgorithms;
  /// Lifetime for phase 2 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  final pulumi.Input<int?>? tunnel1Phase2LifetimeSeconds;
  /// Preshared key of the first VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  final pulumi.Input<String?>? tunnel1PresharedKey;
  /// Percentage of the rekey window for the first VPN tunnel (determined by `tunnel1RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  final pulumi.Input<int?>? tunnel1RekeyFuzzPercentage;
  /// Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the first VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel1RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel1Phase2LifetimeSeconds`.
  final pulumi.Input<int?>? tunnel1RekeyMarginTimeSeconds;
  /// Number of packets in an IKE replay window for the first VPN tunnel. Valid value is between `64` and `2048`.
  final pulumi.Input<int?>? tunnel1ReplayWindowSize;
  /// Action to take when the establishing the tunnel for the first VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  final pulumi.Input<String?>? tunnel1StartupAction;
  /// RFC 6890 link-local address of the first VPN tunnel (VPN Gateway Side).
  final pulumi.Input<String?>? tunnel1VgwInsideAddress;
  /// Public IP address of the second VPN tunnel.
  final pulumi.Input<String?>? tunnel2Address;
  /// BGP ASN number of the second VPN tunnel.
  final pulumi.Input<String?>? tunnel2BgpAsn;
  /// BGP holdtime of the second VPN tunnel.
  final pulumi.Input<int?>? tunnel2BgpHoldtime;
  /// RFC 6890 link-local address of the second VPN tunnel (Customer Gateway Side).
  final pulumi.Input<String?>? tunnel2CgwInsideAddress;
  /// Action to take after DPD timeout occurs for the second VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  final pulumi.Input<String?>? tunnel2DpdTimeoutAction;
  /// Number of seconds after which a DPD timeout occurs for the second VPN tunnel. Valid value is equal or higher than `30`.
  final pulumi.Input<int?>? tunnel2DpdTimeoutSeconds;
  /// Whether to enable the tunnel endpoint lifecycle control feature for the second VPN tunnel. Valid values are `true | false`.
  final pulumi.Input<bool?>? tunnel2EnableTunnelLifecycleControl;
  /// IKE versions that are permitted for the second VPN tunnel. Valid values are `ikev1 | ikev2`.
  final pulumi.Input<List<String>?>? tunnel2IkeVersions;
  /// CIDR block of the inside IP addresses for the second VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  final pulumi.Input<String?>? tunnel2InsideCidr;
  /// Range of inside IPv6 addresses for the second VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  final pulumi.Input<String?>? tunnel2InsideIpv6Cidr;
  /// Options for logging VPN tunnel activity. See `tunnel2LogOptions` below for more details.
  final pulumi.Input<VpnConnectionTunnel2LogOptions?>? tunnel2LogOptions;
  /// List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel2Phase1DhGroupNumbers;
  /// List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel2Phase1EncryptionAlgorithms;
  /// One or more integrity algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel2Phase1IntegrityAlgorithms;
  /// Lifetime for phase 1 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  final pulumi.Input<int?>? tunnel2Phase1LifetimeSeconds;
  /// List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  final pulumi.Input<List<int>?>? tunnel2Phase2DhGroupNumbers;
  /// List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  final pulumi.Input<List<String>?>? tunnel2Phase2EncryptionAlgorithms;
  /// List of one or more integrity algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  final pulumi.Input<List<String>?>? tunnel2Phase2IntegrityAlgorithms;
  /// Lifetime for phase 2 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  final pulumi.Input<int?>? tunnel2Phase2LifetimeSeconds;
  /// Preshared key of the second VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  final pulumi.Input<String?>? tunnel2PresharedKey;
  /// Percentage of the rekey window for the second VPN tunnel (determined by `tunnel2RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  final pulumi.Input<int?>? tunnel2RekeyFuzzPercentage;
  /// Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the second VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel2RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel2Phase2LifetimeSeconds`.
  final pulumi.Input<int?>? tunnel2RekeyMarginTimeSeconds;
  /// Number of packets in an IKE replay window for the second VPN tunnel. Valid value is between `64` and `2048`.
  final pulumi.Input<int?>? tunnel2ReplayWindowSize;
  /// Action to take when the establishing the tunnel for the second VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  final pulumi.Input<String?>? tunnel2StartupAction;
  /// RFC 6890 link-local address of the second VPN tunnel (VPN Gateway Side).
  final pulumi.Input<String?>? tunnel2VgwInsideAddress;
  /// Desired bandwidth specification for the VPN tunnel. Valid values are `standard | large`. `standard` supports up to 1.25 Gbps per tunnel, while `large` supports up to 5 Gbps per tunnel. Not supported when `vpnGatewayId` is specified, or `enableAcceleration` is `true`. In-place updates are supported in the regions described in the [AWS documentation](https://docs.aws.amazon.com/vpn/latest/s2svpn/modify-vpn-connection-options.html#modify-vpn-connection-options-tunnel-bandwidth). In regions where modifying tunnel bandwidth is not supported, changing this option requires first deleting the resource and then creating a new one.
  final pulumi.Input<String?>? tunnelBandwidth;
  /// Indicate whether the VPN tunnels process IPv4 or IPv6 traffic. Valid values are `ipv4 | ipv6`. `ipv6` Supports only EC2 Transit Gateway.
  final pulumi.Input<String?>? tunnelInsideIpVersion;
  /// Type of VPN connection. The only type AWS supports at this time is "ipsec.1".
  final pulumi.Input<String?>? type;
  /// Telemetry for the VPN tunnels. Detailed below.
  final pulumi.Input<List<VpnConnectionVgwTelemetry>?>? vgwTelemetries;
  /// ID of the VPN concentrator to associate with the VPN connection.
  final pulumi.Input<String?>? vpnConcentratorId;
  /// ID of the Virtual Private Gateway.
  final pulumi.Input<String?>? vpnGatewayId;

  /// Creates a new [VpnConnectionState].
  /// [arn] ARN of the VPN Connection.
  /// [coreNetworkArn] ARN of the core network.
  /// [coreNetworkAttachmentArn] ARN of the core network attachment.
  /// [customerGatewayConfiguration] Configuration information for the VPN connection's customer gateway (in the native XML format).
  /// [customerGatewayId] ID of the customer gateway.
  /// [enableAcceleration] Whether to enable acceleration for the VPN connection. Supports only EC2 Transit Gateway.
  /// [localIpv4NetworkCidr] IPv4 CIDR on the customer gateway (on-premises) side of the VPN connection.
  /// [localIpv6NetworkCidr] IPv6 CIDR on the customer gateway (on-premises) side of the VPN connection.
  /// [outsideIpAddressType] Type of VPN endpoint, either a public Site-to-Site VPN or a private Site-to-Site VPN over AWS Direct Connect. Valid values are `PublicIpv4 | PrivateIpv4`.
  /// [presharedKeyArn] ARN of the Secrets Manager secret storing the pre-shared key(s) for the VPN connection. Note that even if it returns a valid Secrets Manager ARN, the pre-shared key(s) will not be stored in Secrets Manager unless the `presharedKeyStorage` argument is set to `SecretsManager`.
  /// [presharedKeyStorage] Storage mode for the pre-shared key (PSK). Valid values are `Standard` (stored in the Site-to-Site VPN service) or `SecretsManager` (stored in AWS Secrets Manager).
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [remoteIpv4NetworkCidr] IPv4 CIDR on the AWS side of the VPN connection.
  /// [remoteIpv6NetworkCidr] IPv6 CIDR on the AWS side of the VPN connection.
  /// [routes] Static routes associated with the VPN connection. Detailed below.
  /// [staticRoutesOnly] Whether the VPN connection uses static routes exclusively. Static routes must be used for devices that don't support BGP.
  /// [tags] Tags to apply to the connection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [transitGatewayAttachmentId] When associated with an EC2 Transit Gateway (`transitGatewayId` argument), the attachment ID. See also the `aws.ec2.Tag` resource for tagging the EC2 Transit Gateway VPN Attachment.
  /// [transitGatewayId] ID of the EC2 Transit Gateway.
  /// [transportTransitGatewayAttachmentId] Attachment ID of the Transit Gateway attachment to Direct Connect Gateway. Required when `outsideIpAddressType` is set to `PrivateIpv4`. The ID is obtained through a data source only.
  /// [tunnel1Address] Public IP address of the first VPN tunnel.
  /// [tunnel1BgpAsn] BGP ASN number of the first VPN tunnel.
  /// [tunnel1BgpHoldtime] BGP holdtime of the first VPN tunnel.
  /// [tunnel1CgwInsideAddress] RFC 6890 link-local address of the first VPN tunnel (Customer Gateway Side).
  /// [tunnel1DpdTimeoutAction] Action to take after DPD timeout occurs for the first VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  /// [tunnel1DpdTimeoutSeconds] Number of seconds after which a DPD timeout occurs for the first VPN tunnel. Valid value is equal or higher than `30`.
  /// [tunnel1EnableTunnelLifecycleControl] Whether to enable the tunnel endpoint lifecycle control feature for the first VPN tunnel. Valid values are `true | false`.
  /// [tunnel1IkeVersions] IKE versions that are permitted for the first VPN tunnel. Valid values are `ikev1 | ikev2`.
  /// [tunnel1InsideCidr] CIDR block of the inside IP addresses for the first VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  /// [tunnel1InsideIpv6Cidr] Range of inside IPv6 addresses for the first VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  /// [tunnel1LogOptions] Options for logging VPN tunnel activity. See `tunnel1LogOptions` below for more details.
  /// [tunnel1Phase1DhGroupNumbers] List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  /// [tunnel1Phase1EncryptionAlgorithms] List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  /// [tunnel1Phase1IntegrityAlgorithms] One or more integrity algorithms that are permitted for the first VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  /// [tunnel1Phase1LifetimeSeconds] Lifetime for phase 1 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  /// [tunnel1Phase2DhGroupNumbers] List of one or more Diffie-Hellman group numbers that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  /// [tunnel1Phase2EncryptionAlgorithms] List of one or more encryption algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  /// [tunnel1Phase2IntegrityAlgorithms] List of one or more integrity algorithms that are permitted for the first VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  /// [tunnel1Phase2LifetimeSeconds] Lifetime for phase 2 of the IKE negotiation for the first VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  /// [tunnel1PresharedKey] Preshared key of the first VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  /// [tunnel1RekeyFuzzPercentage] Percentage of the rekey window for the first VPN tunnel (determined by `tunnel1RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  /// [tunnel1RekeyMarginTimeSeconds] Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the first VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel1RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel1Phase2LifetimeSeconds`.
  /// [tunnel1ReplayWindowSize] Number of packets in an IKE replay window for the first VPN tunnel. Valid value is between `64` and `2048`.
  /// [tunnel1StartupAction] Action to take when the establishing the tunnel for the first VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  /// [tunnel1VgwInsideAddress] RFC 6890 link-local address of the first VPN tunnel (VPN Gateway Side).
  /// [tunnel2Address] Public IP address of the second VPN tunnel.
  /// [tunnel2BgpAsn] BGP ASN number of the second VPN tunnel.
  /// [tunnel2BgpHoldtime] BGP holdtime of the second VPN tunnel.
  /// [tunnel2CgwInsideAddress] RFC 6890 link-local address of the second VPN tunnel (Customer Gateway Side).
  /// [tunnel2DpdTimeoutAction] Action to take after DPD timeout occurs for the second VPN tunnel. Specify restart to restart the IKE initiation. Specify clear to end the IKE session. Valid values are `clear | none | restart`.
  /// [tunnel2DpdTimeoutSeconds] Number of seconds after which a DPD timeout occurs for the second VPN tunnel. Valid value is equal or higher than `30`.
  /// [tunnel2EnableTunnelLifecycleControl] Whether to enable the tunnel endpoint lifecycle control feature for the second VPN tunnel. Valid values are `true | false`.
  /// [tunnel2IkeVersions] IKE versions that are permitted for the second VPN tunnel. Valid values are `ikev1 | ikev2`.
  /// [tunnel2InsideCidr] CIDR block of the inside IP addresses for the second VPN tunnel. Valid value is a size /30 CIDR block from the 169.254.0.0/16 range.
  /// [tunnel2InsideIpv6Cidr] Range of inside IPv6 addresses for the second VPN tunnel. Supports only EC2 Transit Gateway. Valid value is a size /126 CIDR block from the local fd00::/8 range.
  /// [tunnel2LogOptions] Options for logging VPN tunnel activity. See `tunnel2LogOptions` below for more details.
  /// [tunnel2Phase1DhGroupNumbers] List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are ` 2 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  /// [tunnel2Phase1EncryptionAlgorithms] List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  /// [tunnel2Phase1IntegrityAlgorithms] One or more integrity algorithms that are permitted for the second VPN tunnel for phase 1 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  /// [tunnel2Phase1LifetimeSeconds] Lifetime for phase 1 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `28800`.
  /// [tunnel2Phase2DhGroupNumbers] List of one or more Diffie-Hellman group numbers that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `2 | 5 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24`.
  /// [tunnel2Phase2EncryptionAlgorithms] List of one or more encryption algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `AES128 | AES256 | AES128-GCM-16 | AES256-GCM-16`.
  /// [tunnel2Phase2IntegrityAlgorithms] List of one or more integrity algorithms that are permitted for the second VPN tunnel for phase 2 IKE negotiations. Valid values are `SHA1 | SHA2-256 | SHA2-384 | SHA2-512`.
  /// [tunnel2Phase2LifetimeSeconds] Lifetime for phase 2 of the IKE negotiation for the second VPN tunnel, in seconds. Valid value is between `900` and `3600`.
  /// [tunnel2PresharedKey] Preshared key of the second VPN tunnel. The preshared key must be between 8 and 64 characters in length and cannot start with zero(0). Allowed characters are alphanumeric characters, periods(.) and underscores(_). If `presharedKeyStorage` is set to `SecretsManager`, this returns strings indicating the keys are redacted and the actual values are stored in Secrets Manager.
  /// [tunnel2RekeyFuzzPercentage] Percentage of the rekey window for the second VPN tunnel (determined by `tunnel2RekeyMarginTimeSeconds`) during which the rekey time is randomly selected. Valid value is between `0` and `100`.
  /// [tunnel2RekeyMarginTimeSeconds] Margin time, in seconds, before the phase 2 lifetime expires, during which the AWS side of the second VPN connection performs an IKE rekey. The exact time of the rekey is randomly selected based on the value for `tunnel2RekeyFuzzPercentage`. Valid value is between `60` and half of `tunnel2Phase2LifetimeSeconds`.
  /// [tunnel2ReplayWindowSize] Number of packets in an IKE replay window for the second VPN tunnel. Valid value is between `64` and `2048`.
  /// [tunnel2StartupAction] Action to take when the establishing the tunnel for the second VPN connection. By default, your customer gateway device must initiate the IKE negotiation and bring up the tunnel. Specify start for AWS to initiate the IKE negotiation. Valid values are `add | start`.
  /// [tunnel2VgwInsideAddress] RFC 6890 link-local address of the second VPN tunnel (VPN Gateway Side).
  /// [tunnelBandwidth] Desired bandwidth specification for the VPN tunnel. Valid values are `standard | large`. `standard` supports up to 1.25 Gbps per tunnel, while `large` supports up to 5 Gbps per tunnel. Not supported when `vpnGatewayId` is specified, or `enableAcceleration` is `true`. In-place updates are supported in the regions described in the [AWS documentation](https://docs.aws.amazon.com/vpn/latest/s2svpn/modify-vpn-connection-options.html#modify-vpn-connection-options-tunnel-bandwidth). In regions where modifying tunnel bandwidth is not supported, changing this option requires first deleting the resource and then creating a new one.
  /// [tunnelInsideIpVersion] Indicate whether the VPN tunnels process IPv4 or IPv6 traffic. Valid values are `ipv4 | ipv6`. `ipv6` Supports only EC2 Transit Gateway.
  /// [type] Type of VPN connection. The only type AWS supports at this time is "ipsec.1".
  /// [vgwTelemetries] Telemetry for the VPN tunnels. Detailed below.
  /// [vpnConcentratorId] ID of the VPN concentrator to associate with the VPN connection.
  /// [vpnGatewayId] ID of the Virtual Private Gateway.
  const VpnConnectionState({
    this.arn,
    this.coreNetworkArn,
    this.coreNetworkAttachmentArn,
    this.customerGatewayConfiguration,
    this.customerGatewayId,
    this.enableAcceleration,
    this.localIpv4NetworkCidr,
    this.localIpv6NetworkCidr,
    this.outsideIpAddressType,
    this.presharedKeyArn,
    this.presharedKeyStorage,
    this.region,
    this.remoteIpv4NetworkCidr,
    this.remoteIpv6NetworkCidr,
    this.routes,
    this.staticRoutesOnly,
    this.tags,
    this.tagsAll,
    this.transitGatewayAttachmentId,
    this.transitGatewayId,
    this.transportTransitGatewayAttachmentId,
    this.tunnel1Address,
    this.tunnel1BgpAsn,
    this.tunnel1BgpHoldtime,
    this.tunnel1CgwInsideAddress,
    this.tunnel1DpdTimeoutAction,
    this.tunnel1DpdTimeoutSeconds,
    this.tunnel1EnableTunnelLifecycleControl,
    this.tunnel1IkeVersions,
    this.tunnel1InsideCidr,
    this.tunnel1InsideIpv6Cidr,
    this.tunnel1LogOptions,
    this.tunnel1Phase1DhGroupNumbers,
    this.tunnel1Phase1EncryptionAlgorithms,
    this.tunnel1Phase1IntegrityAlgorithms,
    this.tunnel1Phase1LifetimeSeconds,
    this.tunnel1Phase2DhGroupNumbers,
    this.tunnel1Phase2EncryptionAlgorithms,
    this.tunnel1Phase2IntegrityAlgorithms,
    this.tunnel1Phase2LifetimeSeconds,
    this.tunnel1PresharedKey,
    this.tunnel1RekeyFuzzPercentage,
    this.tunnel1RekeyMarginTimeSeconds,
    this.tunnel1ReplayWindowSize,
    this.tunnel1StartupAction,
    this.tunnel1VgwInsideAddress,
    this.tunnel2Address,
    this.tunnel2BgpAsn,
    this.tunnel2BgpHoldtime,
    this.tunnel2CgwInsideAddress,
    this.tunnel2DpdTimeoutAction,
    this.tunnel2DpdTimeoutSeconds,
    this.tunnel2EnableTunnelLifecycleControl,
    this.tunnel2IkeVersions,
    this.tunnel2InsideCidr,
    this.tunnel2InsideIpv6Cidr,
    this.tunnel2LogOptions,
    this.tunnel2Phase1DhGroupNumbers,
    this.tunnel2Phase1EncryptionAlgorithms,
    this.tunnel2Phase1IntegrityAlgorithms,
    this.tunnel2Phase1LifetimeSeconds,
    this.tunnel2Phase2DhGroupNumbers,
    this.tunnel2Phase2EncryptionAlgorithms,
    this.tunnel2Phase2IntegrityAlgorithms,
    this.tunnel2Phase2LifetimeSeconds,
    this.tunnel2PresharedKey,
    this.tunnel2RekeyFuzzPercentage,
    this.tunnel2RekeyMarginTimeSeconds,
    this.tunnel2ReplayWindowSize,
    this.tunnel2StartupAction,
    this.tunnel2VgwInsideAddress,
    this.tunnelBandwidth,
    this.tunnelInsideIpVersion,
    this.type,
    this.vgwTelemetries,
    this.vpnConcentratorId,
    this.vpnGatewayId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkAttachmentArn': ?coreNetworkAttachmentArn,
      'customerGatewayConfiguration': ?customerGatewayConfiguration,
      'customerGatewayId': ?customerGatewayId,
      'enableAcceleration': ?enableAcceleration,
      'localIpv4NetworkCidr': ?localIpv4NetworkCidr,
      'localIpv6NetworkCidr': ?localIpv6NetworkCidr,
      'outsideIpAddressType': ?outsideIpAddressType,
      'presharedKeyArn': ?presharedKeyArn,
      'presharedKeyStorage': ?presharedKeyStorage,
      'region': ?region,
      'remoteIpv4NetworkCidr': ?remoteIpv4NetworkCidr,
      'remoteIpv6NetworkCidr': ?remoteIpv6NetworkCidr,
      'routes': ?pulumi.Input.mapOptionalInputValue<List<VpnConnectionRoute>, List<Map<String, dynamic>>>(routes, (value) => pulumi.Input.encodeList<VpnConnectionRoute, Map<String, dynamic>>(value, (value) => value.toMap())),
      'staticRoutesOnly': ?staticRoutesOnly,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
      'transportTransitGatewayAttachmentId': ?transportTransitGatewayAttachmentId,
      'tunnel1Address': ?tunnel1Address,
      'tunnel1BgpAsn': ?tunnel1BgpAsn,
      'tunnel1BgpHoldtime': ?tunnel1BgpHoldtime,
      'tunnel1CgwInsideAddress': ?tunnel1CgwInsideAddress,
      'tunnel1DpdTimeoutAction': ?tunnel1DpdTimeoutAction,
      'tunnel1DpdTimeoutSeconds': ?tunnel1DpdTimeoutSeconds,
      'tunnel1EnableTunnelLifecycleControl': ?tunnel1EnableTunnelLifecycleControl,
      'tunnel1IkeVersions': ?tunnel1IkeVersions,
      'tunnel1InsideCidr': ?tunnel1InsideCidr,
      'tunnel1InsideIpv6Cidr': ?tunnel1InsideIpv6Cidr,
      'tunnel1LogOptions': ?pulumi.Input.mapOptionalInputValue<VpnConnectionTunnel1LogOptions, Map<String, dynamic>>(tunnel1LogOptions, (value) => value.toMap()),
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
      'tunnel1VgwInsideAddress': ?tunnel1VgwInsideAddress,
      'tunnel2Address': ?tunnel2Address,
      'tunnel2BgpAsn': ?tunnel2BgpAsn,
      'tunnel2BgpHoldtime': ?tunnel2BgpHoldtime,
      'tunnel2CgwInsideAddress': ?tunnel2CgwInsideAddress,
      'tunnel2DpdTimeoutAction': ?tunnel2DpdTimeoutAction,
      'tunnel2DpdTimeoutSeconds': ?tunnel2DpdTimeoutSeconds,
      'tunnel2EnableTunnelLifecycleControl': ?tunnel2EnableTunnelLifecycleControl,
      'tunnel2IkeVersions': ?tunnel2IkeVersions,
      'tunnel2InsideCidr': ?tunnel2InsideCidr,
      'tunnel2InsideIpv6Cidr': ?tunnel2InsideIpv6Cidr,
      'tunnel2LogOptions': ?pulumi.Input.mapOptionalInputValue<VpnConnectionTunnel2LogOptions, Map<String, dynamic>>(tunnel2LogOptions, (value) => value.toMap()),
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
      'tunnel2VgwInsideAddress': ?tunnel2VgwInsideAddress,
      'tunnelBandwidth': ?tunnelBandwidth,
      'tunnelInsideIpVersion': ?tunnelInsideIpVersion,
      'type': ?type,
      'vgwTelemetries': ?pulumi.Input.mapOptionalInputValue<List<VpnConnectionVgwTelemetry>, List<Map<String, dynamic>>>(vgwTelemetries, (value) => pulumi.Input.encodeList<VpnConnectionVgwTelemetry, Map<String, dynamic>>(value, (value) => value.toMap())),
      'vpnConcentratorId': ?vpnConcentratorId,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory VpnConnectionState.fromMap(Map<String, dynamic> map) {
    return VpnConnectionState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      coreNetworkArn: (() { final guardedValue = map['coreNetworkArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      coreNetworkAttachmentArn: (() { final guardedValue = map['coreNetworkAttachmentArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      customerGatewayConfiguration: (() { final guardedValue = map['customerGatewayConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      customerGatewayId: (() { final guardedValue = map['customerGatewayId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enableAcceleration: (() { final guardedValue = map['enableAcceleration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      localIpv4NetworkCidr: (() { final guardedValue = map['localIpv4NetworkCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      localIpv6NetworkCidr: (() { final guardedValue = map['localIpv6NetworkCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      outsideIpAddressType: (() { final guardedValue = map['outsideIpAddressType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      presharedKeyArn: (() { final guardedValue = map['presharedKeyArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      presharedKeyStorage: (() { final guardedValue = map['presharedKeyStorage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      remoteIpv4NetworkCidr: (() { final guardedValue = map['remoteIpv4NetworkCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      remoteIpv6NetworkCidr: (() { final guardedValue = map['remoteIpv6NetworkCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      routes: (() { final guardedValue = map['routes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<VpnConnectionRoute>(guardedValue, (value) => VpnConnectionRoute.fromMap((value as Map).cast<String, dynamic>()))); })(),
      staticRoutesOnly: (() { final guardedValue = map['staticRoutesOnly']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      transitGatewayAttachmentId: (() { final guardedValue = map['transitGatewayAttachmentId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      transitGatewayId: (() { final guardedValue = map['transitGatewayId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      transportTransitGatewayAttachmentId: (() { final guardedValue = map['transportTransitGatewayAttachmentId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1Address: (() { final guardedValue = map['tunnel1Address']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1BgpAsn: (() { final guardedValue = map['tunnel1BgpAsn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1BgpHoldtime: (() { final guardedValue = map['tunnel1BgpHoldtime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1CgwInsideAddress: (() { final guardedValue = map['tunnel1CgwInsideAddress']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1DpdTimeoutAction: (() { final guardedValue = map['tunnel1DpdTimeoutAction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1DpdTimeoutSeconds: (() { final guardedValue = map['tunnel1DpdTimeoutSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1EnableTunnelLifecycleControl: (() { final guardedValue = map['tunnel1EnableTunnelLifecycleControl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      tunnel1IkeVersions: (() { final guardedValue = map['tunnel1IkeVersions']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel1InsideCidr: (() { final guardedValue = map['tunnel1InsideCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1InsideIpv6Cidr: (() { final guardedValue = map['tunnel1InsideIpv6Cidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1LogOptions: (() { final guardedValue = map['tunnel1LogOptions']; if (guardedValue == null) return null; return pulumi.Input.fromValue(VpnConnectionTunnel1LogOptions.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      tunnel1Phase1DhGroupNumbers: (() { final guardedValue = map['tunnel1Phase1DhGroupNumbers']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<int>()); })(),
      tunnel1Phase1EncryptionAlgorithms: (() { final guardedValue = map['tunnel1Phase1EncryptionAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel1Phase1IntegrityAlgorithms: (() { final guardedValue = map['tunnel1Phase1IntegrityAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel1Phase1LifetimeSeconds: (() { final guardedValue = map['tunnel1Phase1LifetimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1Phase2DhGroupNumbers: (() { final guardedValue = map['tunnel1Phase2DhGroupNumbers']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<int>()); })(),
      tunnel1Phase2EncryptionAlgorithms: (() { final guardedValue = map['tunnel1Phase2EncryptionAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel1Phase2IntegrityAlgorithms: (() { final guardedValue = map['tunnel1Phase2IntegrityAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel1Phase2LifetimeSeconds: (() { final guardedValue = map['tunnel1Phase2LifetimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1PresharedKey: (() { final guardedValue = map['tunnel1PresharedKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1RekeyFuzzPercentage: (() { final guardedValue = map['tunnel1RekeyFuzzPercentage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1RekeyMarginTimeSeconds: (() { final guardedValue = map['tunnel1RekeyMarginTimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1ReplayWindowSize: (() { final guardedValue = map['tunnel1ReplayWindowSize']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel1StartupAction: (() { final guardedValue = map['tunnel1StartupAction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel1VgwInsideAddress: (() { final guardedValue = map['tunnel1VgwInsideAddress']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2Address: (() { final guardedValue = map['tunnel2Address']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2BgpAsn: (() { final guardedValue = map['tunnel2BgpAsn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2BgpHoldtime: (() { final guardedValue = map['tunnel2BgpHoldtime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2CgwInsideAddress: (() { final guardedValue = map['tunnel2CgwInsideAddress']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2DpdTimeoutAction: (() { final guardedValue = map['tunnel2DpdTimeoutAction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2DpdTimeoutSeconds: (() { final guardedValue = map['tunnel2DpdTimeoutSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2EnableTunnelLifecycleControl: (() { final guardedValue = map['tunnel2EnableTunnelLifecycleControl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      tunnel2IkeVersions: (() { final guardedValue = map['tunnel2IkeVersions']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel2InsideCidr: (() { final guardedValue = map['tunnel2InsideCidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2InsideIpv6Cidr: (() { final guardedValue = map['tunnel2InsideIpv6Cidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2LogOptions: (() { final guardedValue = map['tunnel2LogOptions']; if (guardedValue == null) return null; return pulumi.Input.fromValue(VpnConnectionTunnel2LogOptions.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      tunnel2Phase1DhGroupNumbers: (() { final guardedValue = map['tunnel2Phase1DhGroupNumbers']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<int>()); })(),
      tunnel2Phase1EncryptionAlgorithms: (() { final guardedValue = map['tunnel2Phase1EncryptionAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel2Phase1IntegrityAlgorithms: (() { final guardedValue = map['tunnel2Phase1IntegrityAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel2Phase1LifetimeSeconds: (() { final guardedValue = map['tunnel2Phase1LifetimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2Phase2DhGroupNumbers: (() { final guardedValue = map['tunnel2Phase2DhGroupNumbers']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<int>()); })(),
      tunnel2Phase2EncryptionAlgorithms: (() { final guardedValue = map['tunnel2Phase2EncryptionAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel2Phase2IntegrityAlgorithms: (() { final guardedValue = map['tunnel2Phase2IntegrityAlgorithms']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      tunnel2Phase2LifetimeSeconds: (() { final guardedValue = map['tunnel2Phase2LifetimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2PresharedKey: (() { final guardedValue = map['tunnel2PresharedKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2RekeyFuzzPercentage: (() { final guardedValue = map['tunnel2RekeyFuzzPercentage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2RekeyMarginTimeSeconds: (() { final guardedValue = map['tunnel2RekeyMarginTimeSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2ReplayWindowSize: (() { final guardedValue = map['tunnel2ReplayWindowSize']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tunnel2StartupAction: (() { final guardedValue = map['tunnel2StartupAction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnel2VgwInsideAddress: (() { final guardedValue = map['tunnel2VgwInsideAddress']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnelBandwidth: (() { final guardedValue = map['tunnelBandwidth']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tunnelInsideIpVersion: (() { final guardedValue = map['tunnelInsideIpVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      vgwTelemetries: (() { final guardedValue = map['vgwTelemetries']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<VpnConnectionVgwTelemetry>(guardedValue, (value) => VpnConnectionVgwTelemetry.fromMap((value as Map).cast<String, dynamic>()))); })(),
      vpnConcentratorId: (() { final guardedValue = map['vpnConcentratorId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      vpnGatewayId: (() { final guardedValue = map['vpnGatewayId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
