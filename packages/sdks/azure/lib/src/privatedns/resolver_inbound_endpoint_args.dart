// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resolver_inbound_endpoint_ip_configurations.dart';

/// {@template pulumi_privatedns_resolver_inbound_endpoint_resolver_inbound_endpoint_args_doc}
/// The set of arguments for ResolverInboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_privatedns_resolver_inbound_endpoint_resolver_inbound_endpoint_args_doc}
class const ResolverInboundEndpointArgs({
  /// One `ipConfigurations` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ResolverInboundEndpointIpConfigurations>
  ipConfigurations,

  /// Specifies the Azure Region where the Private DNS Resolver Inbound Endpoint should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Private DNS Resolver Inbound Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Private DNS Resolver Inbound Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> privateDnsResolverId,

  /// A mapping of tags which should be assigned to the Private DNS Resolver Inbound Endpoint.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            ResolverInboundEndpointIpConfigurations,
            Map<String, dynamic>
          >(ipConfigurations, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'privateDnsResolverId': privateDnsResolverId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigurations: pulumi.decodeObjectInput(
        map['ipConfigurations'],
        ResolverInboundEndpointIpConfigurations.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsResolverId: pulumi.decodeInput(
        map['privateDnsResolverId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
