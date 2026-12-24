// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_outbound_endpoint_args_doc}
/// Arguments for getOutboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_outbound_endpoint_args_doc}
class const GetOutboundEndpointArgs({
  /// The name of the DNS resolver.
  required final pulumi.Input<String> dnsResolverName,

  /// The name of the outbound endpoint for the DNS resolver.
  required final pulumi.Input<String> outboundEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': dnsResolverName,
      'outboundEndpointName': outboundEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeInput(
        map['dnsResolverName'],
        pulumi.decodeString,
      ),
      outboundEndpointName: pulumi.decodeInput(
        map['outboundEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
