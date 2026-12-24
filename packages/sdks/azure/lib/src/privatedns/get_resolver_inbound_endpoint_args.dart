// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_inbound_endpoint_get_resolver_inbound_endpoint_args_doc}
/// Arguments for getResolverInboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_inbound_endpoint_get_resolver_inbound_endpoint_args_doc}
class const GetResolverInboundEndpointArgs({
  /// Name of the Private DNS Resolver Inbound Endpoint.
  required final pulumi.Input<String> name,

  /// ID of the Private DNS Resolver.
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
