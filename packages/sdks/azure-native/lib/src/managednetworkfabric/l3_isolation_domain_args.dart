// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_route_configuration.dart';
import 'connected_subnet_route_policy.dart';

/// {@template pulumi_managednetworkfabric_l3_isolation_domain_args_doc}
/// The set of arguments for L3IsolationDomain.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_l3_isolation_domain_args_doc}
class L3IsolationDomainArgs {
  /// Aggregate route configurations.
  final pulumi.Input<AggregateRouteConfiguration?>? aggregateRouteConfiguration;

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// Connected Subnet RoutePolicy
  final pulumi.Input<ConnectedSubnetRoutePolicy?>? connectedSubnetRoutePolicy;

  /// Name of the L3 Isolation Domain.
  final pulumi.Input<String?>? l3IsolationDomainName;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// ARM Resource ID of the Network Fabric.
  final pulumi.Input<String> networkFabricId;

  /// Advertise Connected Subnets. Ex: "True" | "False".
  final pulumi.Input<dynamic>? redistributeConnectedSubnets;

  /// Advertise Static Routes. Ex: "True" | "False".
  final pulumi.Input<dynamic>? redistributeStaticRoutes;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [L3IsolationDomainArgs].
  /// [aggregateRouteConfiguration] Aggregate route configurations.
  /// [annotation] Switch configuration description.
  /// [connectedSubnetRoutePolicy] Connected Subnet RoutePolicy
  /// [l3IsolationDomainName] Name of the L3 Isolation Domain.
  /// [location] The geo-location where the resource lives
  /// [networkFabricId] ARM Resource ID of the Network Fabric.
  /// [redistributeConnectedSubnets] Advertise Connected Subnets. Ex: "True" | "False".
  /// [redistributeStaticRoutes] Advertise Static Routes. Ex: "True" | "False".
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    this.aggregateRouteConfiguration,
    this.annotation,
    this.connectedSubnetRoutePolicy,
    this.l3IsolationDomainName,
    this.location,
    required this.networkFabricId,
    pulumi.Input<dynamic>? redistributeConnectedSubnets,
    pulumi.Input<dynamic>? redistributeStaticRoutes,
    required this.resourceGroupName,
    this.tags,
  }) : redistributeConnectedSubnets =
           redistributeConnectedSubnets ?? pulumi.Input.fromValue('True'),
       redistributeStaticRoutes =
           redistributeStaticRoutes ?? pulumi.Input.fromValue('False');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateRouteConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AggregateRouteConfiguration,
            Map<String, dynamic>
          >(aggregateRouteConfiguration, (value) => value.toMap()),
      'annotation': ?annotation,
      'connectedSubnetRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectedSubnetRoutePolicy,
            Map<String, dynamic>
          >(connectedSubnetRoutePolicy, (value) => value.toMap()),
      'l3IsolationDomainName': ?l3IsolationDomainName,
      'location': ?location,
      'networkFabricId': networkFabricId,
      'redistributeConnectedSubnets': ?redistributeConnectedSubnets,
      'redistributeStaticRoutes': ?redistributeStaticRoutes,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateRouteConfiguration: pulumi.decodeOptionalObjectInput(
        map['aggregateRouteConfiguration'],
        AggregateRouteConfiguration.fromMap,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      connectedSubnetRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['connectedSubnetRoutePolicy'],
        ConnectedSubnetRoutePolicy.fromMap,
      ),
      l3IsolationDomainName: pulumi.decodeOptionalInput(
        map['l3IsolationDomainName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFabricId: pulumi.decodeInput(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      redistributeConnectedSubnets: pulumi.decodeOptionalInput(
        map['redistributeConnectedSubnets'],
        (value) => value,
      ),
      redistributeStaticRoutes: pulumi.decodeOptionalInput(
        map['redistributeStaticRoutes'],
        (value) => value,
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
