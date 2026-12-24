// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_outbound_endpoint_get_resolver_outbound_endpoint_args_doc}
/// Arguments for getResolverOutboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_outbound_endpoint_get_resolver_outbound_endpoint_args_doc}
class const GetResolverOutboundEndpointArgs({
  /// Name of the Private DNS Resolver Outbound Endpoint.
  required final pulumi.Input<String> name,

  /// ID of the Private DNS Resolver Outbound Endpoint.
  required final pulumi.Input<String> privateDnsResolverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateDnsResolverId': privateDnsResolverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateDnsResolverId: pulumi.decodeInput(
        map['privateDnsResolverId'],
        pulumi.decodeString,
      ),
    );
  }
}
