// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_manager_azure_endpoint_custom_header.dart';
import 'traffic_manager_azure_endpoint_subnet.dart';

/// {@template pulumi_network_traffic_manager_azure_endpoint_traffic_manager_azure_endpoint_args_doc}
/// The set of arguments for TrafficManagerAzureEndpoint.
/// {@endtemplate}
/// {@macro pulumi_network_traffic_manager_azure_endpoint_traffic_manager_azure_endpoint_args_doc}
class const TrafficManagerAzureEndpointArgs({
  /// If Always Serve is enabled, probing for endpoint health will be disabled and endpoints will be included in the traffic routing method. Defaults to `false`.
  final pulumi.Input<bool?>? alwaysServeEnabled,

  /// One or more `customHeader` blocks as defined below.
  final pulumi.Input<List<TrafficManagerAzureEndpointCustomHeader>?>?
  customHeaders,

  /// Is the endpoint enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A list of Geographic Regions used to distribute traffic, such as `WORLD`, `UK` or `DE`. The same location can't be specified in two endpoints. [See the Geographic Hierarchies documentation for more information](https://docs.microsoft.com/rest/api/trafficmanager/geographichierarchies/getdefault).
  final pulumi.Input<List<String>?>? geoMappings,

  /// The name of the Azure Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the priority of this Endpoint, this must be specified for Profiles using the `Priority` traffic routing method. Supports values between 1 and 1000, with no Endpoints sharing the same value. If omitted the value will be computed in order of creation.
  final pulumi.Input<int?>? priority,

  /// The ID of the Traffic Manager Profile that this Azure Endpoint should be created within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> profileId,

  /// One or more `subnet` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<TrafficManagerAzureEndpointSubnet>?>? subnets,

  /// The ID of the Azure Resource which should be used as a target.
  required final pulumi.Input<String> targetResourceId,

  /// Specifies how much traffic should be distributed to this endpoint, this must be specified for Profiles using the Weighted traffic routing method. Valid values are between `1` and `1000`. Defaults to `1`.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysServeEnabled': ?alwaysServeEnabled,
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficManagerAzureEndpointCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficManagerAzureEndpointCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'geoMappings': ?geoMappings,
      'name': ?name,
      'priority': ?priority,
      'profileId': profileId,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficManagerAzureEndpointSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficManagerAzureEndpointSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResourceId': targetResourceId,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysServeEnabled: pulumi.decodeOptionalInput(
        map['alwaysServeEnabled'],
        pulumi.decodeBool,
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficManagerAzureEndpointCustomHeader.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      geoMappings: pulumi.decodeOptionalInput(
        map['geoMappings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficManagerAzureEndpointSubnet.fromMap,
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
