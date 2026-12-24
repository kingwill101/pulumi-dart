// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_properties_custom_headers_item_response.dart';
import 'endpoint_properties_subnets_item_response.dart';

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// If Always Serve is enabled, probing for endpoint health will be disabled and endpoints will be included in the traffic routing method.
  final String? alwaysServe,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of custom headers.
  final List<EndpointPropertiesCustomHeadersItemResponse>? customHeaders,

  /// Specifies the location of the external or nested endpoints when using the 'Performance' traffic routing method.
  final String? endpointLocation,

  /// The monitoring status of the endpoint.
  final String? endpointMonitorStatus,

  /// The status of the endpoint. If the endpoint is Enabled, it is probed for endpoint health and is included in the traffic routing method.
  final String? endpointStatus,

  /// The list of countries/regions mapped to this endpoint when using the 'Geographic' traffic routing method. Please consult Traffic Manager Geographic documentation for a full list of accepted values.
  final List<String>? geoMapping,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/trafficManagerProfiles/{resourceName}
  final String? id,

  /// The minimum number of endpoints that must be available in the child profile in order for the parent profile to be considered available. Only applicable to endpoint of type 'NestedEndpoints'.
  final double? minChildEndpoints,

  /// The minimum number of IPv4 (DNS record type A) endpoints that must be available in the child profile in order for the parent profile to be considered available. Only applicable to endpoint of type 'NestedEndpoints'.
  final double? minChildEndpointsIPv4,

  /// The minimum number of IPv6 (DNS record type AAAA) endpoints that must be available in the child profile in order for the parent profile to be considered available. Only applicable to endpoint of type 'NestedEndpoints'.
  final double? minChildEndpointsIPv6,

  /// The name of the resource
  final String? name,

  /// The priority of this endpoint when using the 'Priority' traffic routing method. Possible values are from 1 to 1000, lower values represent higher priority. This is an optional parameter.  If specified, it must be specified on all endpoints, and no two endpoints can share the same priority value.
  final double? priority,

  /// The list of subnets, IP addresses, and/or address ranges mapped to this endpoint when using the 'Subnet' traffic routing method. An empty list will match all ranges not covered by other endpoints.
  final List<EndpointPropertiesSubnetsItemResponse>? subnets,

  /// The fully-qualified DNS name or IP address of the endpoint. Traffic Manager returns this value in DNS responses to direct traffic to this endpoint.
  final String? target,

  /// The Azure Resource URI of the of the endpoint. Not applicable to endpoints of type 'ExternalEndpoints'.
  final String? targetResourceId,

  /// The type of the resource. Ex- Microsoft.Network/trafficManagerProfiles.
  final String? type,

  /// The weight of this endpoint when using the 'Weighted' traffic routing method. Possible values are from 1 to 1000.
  final double? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysServe': ?alwaysServe,
      'azureApiVersion': ?azureApiVersion,
      'customHeaders': ?switch (customHeaders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EndpointPropertiesCustomHeadersItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpointLocation': ?endpointLocation,
      'endpointMonitorStatus': ?endpointMonitorStatus,
      'endpointStatus': ?endpointStatus,
      'geoMapping': ?geoMapping,
      'id': ?id,
      'minChildEndpoints': ?minChildEndpoints,
      'minChildEndpointsIPv4': ?minChildEndpointsIPv4,
      'minChildEndpointsIPv6': ?minChildEndpointsIPv6,
      'name': ?name,
      'priority': ?priority,
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EndpointPropertiesSubnetsItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'target': ?target,
      'targetResourceId': ?targetResourceId,
      'type': ?type,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysServe: pulumi.decodeOptional(
        map['alwaysServe'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customHeaders: pulumi.decodeOptional(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointPropertiesCustomHeadersItemResponse.fromMap,
        ),
      ),
      endpointLocation: pulumi.decodeOptional(
        map['endpointLocation'],
        pulumi.decodeString,
      ),
      endpointMonitorStatus: pulumi.decodeOptional(
        map['endpointMonitorStatus'],
        pulumi.decodeString,
      ),
      endpointStatus: pulumi.decodeOptional(
        map['endpointStatus'],
        pulumi.decodeString,
      ),
      geoMapping: pulumi.decodeOptional(
        map['geoMapping'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minChildEndpoints: pulumi.decodeOptional(
        map['minChildEndpoints'],
        pulumi.decodeNumber,
      ),
      minChildEndpointsIPv4: pulumi.decodeOptional(
        map['minChildEndpointsIPv4'],
        pulumi.decodeNumber,
      ),
      minChildEndpointsIPv6: pulumi.decodeOptional(
        map['minChildEndpointsIPv6'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointPropertiesSubnetsItemResponse.fromMap,
        ),
      ),
      target: pulumi.decodeOptional(map['target'], pulumi.decodeString),
      targetResourceId: pulumi.decodeOptional(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weight: pulumi.decodeOptional(map['weight'], pulumi.decodeNumber),
    );
  }
}
