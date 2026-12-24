// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_route_configuration_response.dart';
import 'connected_subnet_route_policy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getL3IsolationDomain.
class GetL3IsolationDomainResult {
  /// Administrative state of the resource.
  final String? administrativeState;

  /// Aggregate route configurations.
  final AggregateRouteConfigurationResponse? aggregateRouteConfiguration;

  /// Switch configuration description.
  final String? annotation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration state of the resource.
  final String? configurationState;

  /// Connected Subnet RoutePolicy
  final ConnectedSubnetRoutePolicyResponse? connectedSubnetRoutePolicy;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// ARM Resource ID of the Network Fabric.
  final String? networkFabricId;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Advertise Connected Subnets. Ex: "True" | "False".
  final String? redistributeConnectedSubnets;

  /// Advertise Static Routes. Ex: "True" | "False".
  final String? redistributeStaticRoutes;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetL3IsolationDomainResult].
  /// [administrativeState] Administrative state of the resource.
  /// [aggregateRouteConfiguration] Aggregate route configurations.
  /// [annotation] Switch configuration description.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationState] Configuration state of the resource.
  /// [connectedSubnetRoutePolicy] Connected Subnet RoutePolicy
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [networkFabricId] ARM Resource ID of the Network Fabric.
  /// [provisioningState] Provisioning state of the resource.
  /// [redistributeConnectedSubnets] Advertise Connected Subnets. Ex: "True" | "False".
  /// [redistributeStaticRoutes] Advertise Static Routes. Ex: "True" | "False".
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.administrativeState,
    this.aggregateRouteConfiguration,
    this.annotation,
    this.azureApiVersion,
    this.configurationState,
    this.connectedSubnetRoutePolicy,
    this.id,
    this.location,
    this.name,
    this.networkFabricId,
    this.provisioningState,
    String? redistributeConnectedSubnets,
    String? redistributeStaticRoutes,
    this.systemData,
    this.tags,
    this.type,
  }) : redistributeConnectedSubnets = redistributeConnectedSubnets ?? 'True',
       redistributeStaticRoutes = redistributeStaticRoutes ?? 'False';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'aggregateRouteConfiguration': ?aggregateRouteConfiguration?.toMap(),
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'connectedSubnetRoutePolicy': ?connectedSubnetRoutePolicy?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkFabricId': ?networkFabricId,
      'provisioningState': ?provisioningState,
      'redistributeConnectedSubnets': ?redistributeConnectedSubnets,
      'redistributeStaticRoutes': ?redistributeStaticRoutes,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      aggregateRouteConfiguration: pulumi.decodeNullableObject(
        map['aggregateRouteConfiguration'],
        AggregateRouteConfigurationResponse.fromMap,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      connectedSubnetRoutePolicy: pulumi.decodeNullableObject(
        map['connectedSubnetRoutePolicy'],
        ConnectedSubnetRoutePolicyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFabricId: pulumi.decodeOptional(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      redistributeConnectedSubnets: pulumi.decodeOptional(
        map['redistributeConnectedSubnets'],
        pulumi.decodeString,
      ),
      redistributeStaticRoutes: pulumi.decodeOptional(
        map['redistributeStaticRoutes'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
