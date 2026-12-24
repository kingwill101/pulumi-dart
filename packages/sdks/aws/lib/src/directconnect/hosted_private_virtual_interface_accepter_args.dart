// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_hosted_private_virtual_interface_accepter_hosted_private_virtual_interface_accepter_args_doc}
/// The set of arguments for HostedPrivateVirtualInterfaceAccepter.
/// {@endtemplate}
/// {@macro pulumi_directconnect_hosted_private_virtual_interface_accepter_hosted_private_virtual_interface_accepter_args_doc}
class const HostedPrivateVirtualInterfaceAccepterArgs({
  /// The ID of the Direct Connect gateway to which to connect the virtual interface.
  final pulumi.Input<String?>? dxGatewayId,

  /// The number of inbound IPv4 route prefixes to allocate to the virtual interface. Must be at least `0`. If not specified, AWS applies the default allocation of `100`.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv4,

  /// The number of inbound IPv6 route prefixes to allocate to the virtual interface. Must be at least `0`. If not specified, AWS applies the default allocation of `100`.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv6,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Direct Connect virtual interface to accept.
  required final pulumi.Input<String> virtualInterfaceId,

  /// The ID of the virtual private gateway to which to connect the virtual interface.
  final pulumi.Input<String?>? vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dxGatewayId': ?dxGatewayId,
      'prefixPoolAllocatedCountIpv4': ?prefixPoolAllocatedCountIpv4,
      'prefixPoolAllocatedCountIpv6': ?prefixPoolAllocatedCountIpv6,
      'region': ?region,
      'tags': ?tags,
      'virtualInterfaceId': virtualInterfaceId,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dxGatewayId: pulumi.decodeOptionalInput(
        map['dxGatewayId'],
        pulumi.decodeString,
      ),
      prefixPoolAllocatedCountIpv4: pulumi.decodeOptionalInput(
        map['prefixPoolAllocatedCountIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolAllocatedCountIpv6: pulumi.decodeOptionalInput(
        map['prefixPoolAllocatedCountIpv6'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualInterfaceId: pulumi.decodeInput(
        map['virtualInterfaceId'],
        pulumi.decodeString,
      ),
      vpnGatewayId: pulumi.decodeOptionalInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
