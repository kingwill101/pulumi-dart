// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_configuration.dart';

/// {@template pulumi_dnsresolver_inbound_endpoint_args_doc}
/// The set of arguments for InboundEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_inbound_endpoint_args_doc}
class const InboundEndpointArgs({
  /// The name of the DNS resolver.
  required final pulumi.Input<String> dnsResolverName,

  /// The name of the inbound endpoint for the DNS resolver.
  final pulumi.Input<String?>? inboundEndpointName,

  /// IP configurations for the inbound endpoint.
  required final pulumi.Input<List<IpConfiguration>> ipConfigurations,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': dnsResolverName,
      'inboundEndpointName': ?inboundEndpointName,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<IpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<IpConfiguration, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeInput(
        map['dnsResolverName'],
        pulumi.decodeString,
      ),
      inboundEndpointName: pulumi.decodeOptionalInput(
        map['inboundEndpointName'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(value, IpConfiguration.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
