// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_authentication_option.dart';
import 'get_endpoint_client_connect_option.dart';
import 'get_endpoint_client_login_banner_option.dart';
import 'get_endpoint_client_route_enforcement_option.dart';
import 'get_endpoint_connection_log_option.dart';
import 'get_endpoint_filter.dart';
import 'get_endpoint_transit_gateway_configuration.dart';

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// The ARN of the Client VPN endpoint.
  final String? arn,

  /// Information about the authentication method used by the Client VPN endpoint.
  final List<GetEndpointAuthenticationOption>? authenticationOptions,

  /// IPv4 address range, in CIDR notation, from which client IP addresses are assigned.
  final String? clientCidrBlock,

  /// The options for managing connection authorization for new client connections.
  final List<GetEndpointClientConnectOption>? clientConnectOptions,

  /// Options for enabling a customizable text banner that will be displayed on AWS provided clients when a VPN session is established.
  final List<GetEndpointClientLoginBannerOption>? clientLoginBannerOptions,

  /// Options for enforce administrator defined routes on devices connected through the VPN.
  final List<GetEndpointClientRouteEnforcementOption>?
  clientRouteEnforcementOptions,
  final String? clientVpnEndpointId,

  /// Information about the client connection logging options for the Client VPN endpoint.
  final List<GetEndpointConnectionLogOption>? connectionLogOptions,

  /// Brief description of the endpoint.
  final String? description,

  /// DNS name to be used by clients when connecting to the Client VPN endpoint.
  final String? dnsName,

  /// Information about the DNS servers to be used for DNS resolution.
  final List<String>? dnsServers,

  /// IP address type for the Client VPN endpoint.
  final String? endpointIpAddressType,
  final List<GetEndpointFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// IDs of the security groups for the target network associated with the Client VPN endpoint.
  final List<String>? securityGroupIds,

  /// Whether the self-service portal for the Client VPN endpoint is enabled.
  final String? selfServicePortal,

  /// The URL of the self-service portal.
  final String? selfServicePortalUrl,

  /// The ARN of the server certificate.
  final String? serverCertificateArn,

  /// The maximum VPN session duration time in hours.
  final int? sessionTimeoutHours,

  /// Whether split-tunnel is enabled in the AWS Client VPN endpoint.
  final bool? splitTunnel,
  final Map<String, String>? tags,

  /// IP address type for traffic within the Client VPN tunnel.
  final String? trafficIpAddressType,

  /// ID of the Transit Gateway to which the Client VPN endpoint is associated.
  final List<GetEndpointTransitGatewayConfiguration>?
  transitGatewayConfigurations,

  /// Transport protocol used by the Client VPN endpoint.
  final String? transportProtocol,

  /// ID of the VPC associated with the Client VPN endpoint.
  final String? vpcId,

  /// Port number for the Client VPN endpoint.
  final int? vpnPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authenticationOptions': ?switch (authenticationOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointAuthenticationOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientCidrBlock': ?clientCidrBlock,
      'clientConnectOptions': ?switch (clientConnectOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointClientConnectOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientLoginBannerOptions': ?switch (clientLoginBannerOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointClientLoginBannerOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientRouteEnforcementOptions': ?switch (clientRouteEnforcementOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointClientRouteEnforcementOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientVpnEndpointId': ?clientVpnEndpointId,
      'connectionLogOptions': ?switch (connectionLogOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointConnectionLogOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'dnsName': ?dnsName,
      'dnsServers': ?dnsServers,
      'endpointIpAddressType': ?endpointIpAddressType,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEndpointFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'selfServicePortal': ?selfServicePortal,
      'selfServicePortalUrl': ?selfServicePortalUrl,
      'serverCertificateArn': ?serverCertificateArn,
      'sessionTimeoutHours': ?sessionTimeoutHours,
      'splitTunnel': ?splitTunnel,
      'tags': ?tags,
      'trafficIpAddressType': ?trafficIpAddressType,
      'transitGatewayConfigurations': ?switch (transitGatewayConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointTransitGatewayConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'transportProtocol': ?transportProtocol,
      'vpcId': ?vpcId,
      'vpnPort': ?vpnPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authenticationOptions: pulumi.decodeOptional(
        map['authenticationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointAuthenticationOption.fromMap,
        ),
      ),
      clientCidrBlock: pulumi.decodeOptional(
        map['clientCidrBlock'],
        pulumi.decodeString,
      ),
      clientConnectOptions: pulumi.decodeOptional(
        map['clientConnectOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointClientConnectOption.fromMap,
        ),
      ),
      clientLoginBannerOptions: pulumi.decodeOptional(
        map['clientLoginBannerOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointClientLoginBannerOption.fromMap,
        ),
      ),
      clientRouteEnforcementOptions: pulumi.decodeOptional(
        map['clientRouteEnforcementOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointClientRouteEnforcementOption.fromMap,
        ),
      ),
      clientVpnEndpointId: pulumi.decodeOptional(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      connectionLogOptions: pulumi.decodeOptional(
        map['connectionLogOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointConnectionLogOption.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpointIpAddressType: pulumi.decodeOptional(
        map['endpointIpAddressType'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetEndpointFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selfServicePortal: pulumi.decodeOptional(
        map['selfServicePortal'],
        pulumi.decodeString,
      ),
      selfServicePortalUrl: pulumi.decodeOptional(
        map['selfServicePortalUrl'],
        pulumi.decodeString,
      ),
      serverCertificateArn: pulumi.decodeOptional(
        map['serverCertificateArn'],
        pulumi.decodeString,
      ),
      sessionTimeoutHours: pulumi.decodeOptional(
        map['sessionTimeoutHours'],
        pulumi.decodeInt,
      ),
      splitTunnel: pulumi.decodeOptional(map['splitTunnel'], pulumi.decodeBool),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficIpAddressType: pulumi.decodeOptional(
        map['trafficIpAddressType'],
        pulumi.decodeString,
      ),
      transitGatewayConfigurations: pulumi.decodeOptional(
        map['transitGatewayConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointTransitGatewayConfiguration.fromMap,
        ),
      ),
      transportProtocol: pulumi.decodeOptional(
        map['transportProtocol'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      vpnPort: pulumi.decodeOptional(map['vpnPort'], pulumi.decodeInt),
    );
  }
}
