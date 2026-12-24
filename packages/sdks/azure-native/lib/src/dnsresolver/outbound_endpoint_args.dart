// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_outbound_endpoint_args_doc}
/// The set of arguments for OutboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_outbound_endpoint_args_doc}
class const OutboundEndpointArgs({
  /// The name of the DNS resolver.
  required final pulumi.Input<String> dnsResolverName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the outbound endpoint for the DNS resolver.
  final pulumi.Input<String?>? outboundEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the subnet used for the outbound endpoint.
  required final pulumi.Input<SubResource> subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': dnsResolverName,
      'location': ?location,
      'outboundEndpointName': ?outboundEndpointName,
      'resourceGroupName': resourceGroupName,
      'subnet': pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
        subnet,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeInput(
        map['dnsResolverName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      outboundEndpointName: pulumi.decodeOptionalInput(
        map['outboundEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeObjectInput(map['subnet'], SubResource.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
