// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_manager_nested_endpoint_custom_header.dart';
import 'traffic_manager_nested_endpoint_subnet.dart';

/// {@template pulumi_network_traffic_manager_nested_endpoint_traffic_manager_nested_endpoint_args_doc}
/// The set of arguments for TrafficManagerNestedEndpoint.
/// {@endtemplate}
/// {@macro pulumi_network_traffic_manager_nested_endpoint_traffic_manager_nested_endpoint_args_doc}
class const TrafficManagerNestedEndpointArgs({
  /// One or more `customHeader` blocks as defined below.
  final pulumi.Input<List<TrafficManagerNestedEndpointCustomHeader>?>?
  customHeaders,

  /// Is the endpoint enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the Azure location of the Endpoint, this must be specified for Profiles using the `Performance` routing method.
  final pulumi.Input<String?>? endpointLocation,

  /// A list of Geographic Regions used to distribute traffic, such as `WORLD`, `UK` or `DE`. The same location can't be specified in two endpoints. [See the Geographic Hierarchies documentation for more information](https://docs.microsoft.com/rest/api/trafficmanager/geographichierarchies/getdefault).
  final pulumi.Input<List<String>?>? geoMappings,

  /// This argument specifies the minimum number of endpoints that must be ‘online’ in the child profile in order for the parent profile to direct traffic to any of the endpoints in that child profile. This value must be larger than `0`.
  ///
  /// &gt; **Note:** If `minChildEndpoints` is less than either `minimumRequiredChildEndpointsIpv4` or `minimumRequiredChildEndpointsIpv6`, then it won't have any effect.
  required final pulumi.Input<int> minimumChildEndpoints,

  /// This argument specifies the minimum number of IPv4 (DNS record type A) endpoints that must be ‘online’ in the child profile in order for the parent profile to direct traffic to any of the endpoints in that child profile. This argument only applies to Endpoints of type `nestedEndpoints` and
  final pulumi.Input<int?>? minimumRequiredChildEndpointsIpv4,

  /// This argument specifies the minimum number of IPv6 (DNS record type AAAA) endpoints that must be ‘online’ in the child profile in order for the parent profile to direct traffic to any of the endpoints in that child profile. This argument only applies to Endpoints of type `nestedEndpoints` and
  final pulumi.Input<int?>? minimumRequiredChildEndpointsIpv6,

  /// The name of the External Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the priority of this Endpoint, this must be specified for Profiles using the `Priority` traffic routing method. Supports values between 1 and 1000, with no Endpoints sharing the same value. If omitted the value will be computed in order of creation.
  final pulumi.Input<int?>? priority,

  /// The ID of the Traffic Manager Profile that this External Endpoint should be created within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> profileId,

  /// One or more `subnet` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<TrafficManagerNestedEndpointSubnet>?>? subnets,

  /// The resource id of an Azure resource to target.
  required final pulumi.Input<String> targetResourceId,

  /// Specifies how much traffic should be distributed to this endpoint, this must be specified for Profiles using the Weighted traffic routing method. Valid values are between `1` and `1000`. Defaults to `1`.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficManagerNestedEndpointCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficManagerNestedEndpointCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'endpointLocation': ?endpointLocation,
      'geoMappings': ?geoMappings,
      'minimumChildEndpoints': minimumChildEndpoints,
      'minimumRequiredChildEndpointsIpv4': ?minimumRequiredChildEndpointsIpv4,
      'minimumRequiredChildEndpointsIpv6': ?minimumRequiredChildEndpointsIpv6,
      'name': ?name,
      'priority': ?priority,
      'profileId': profileId,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficManagerNestedEndpointSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficManagerNestedEndpointSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResourceId': targetResourceId,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficManagerNestedEndpointCustomHeader.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointLocation: pulumi.decodeOptionalInput(
        map['endpointLocation'],
        pulumi.decodeString,
      ),
      geoMappings: pulumi.decodeOptionalInput(
        map['geoMappings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minimumChildEndpoints: pulumi.decodeInput(
        map['minimumChildEndpoints'],
        pulumi.decodeInt,
      ),
      minimumRequiredChildEndpointsIpv4: pulumi.decodeOptionalInput(
        map['minimumRequiredChildEndpointsIpv4'],
        pulumi.decodeInt,
      ),
      minimumRequiredChildEndpointsIpv6: pulumi.decodeOptionalInput(
        map['minimumRequiredChildEndpointsIpv6'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficManagerNestedEndpointSubnet.fromMap,
        ),
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
