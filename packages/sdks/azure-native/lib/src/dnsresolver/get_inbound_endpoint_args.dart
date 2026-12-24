// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_inbound_endpoint_args_doc}
/// Arguments for getInboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_inbound_endpoint_args_doc}
class const GetInboundEndpointArgs({
  /// The name of the DNS resolver.
  required final pulumi.Input<String> dnsResolverName,

  /// The name of the inbound endpoint for the DNS resolver.
  required final pulumi.Input<String> inboundEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': dnsResolverName,
      'inboundEndpointName': inboundEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeInput(
        map['dnsResolverName'],
        pulumi.decodeString,
      ),
      inboundEndpointName: pulumi.decodeInput(
        map['inboundEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
