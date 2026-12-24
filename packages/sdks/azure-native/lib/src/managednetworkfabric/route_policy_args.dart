// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_policy_statement_properties.dart';

/// {@template pulumi_managednetworkfabric_route_policy_args_doc}
/// The set of arguments for RoutePolicy.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_route_policy_args_doc}
class RoutePolicyArgs {
  /// AddressFamilyType. This parameter decides whether the given ipv4 or ipv6 route policy.
  final pulumi.Input<dynamic>? addressFamilyType;

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  final pulumi.Input<dynamic>? defaultAction;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Arm Resource ID of Network Fabric.
  final pulumi.Input<String> networkFabricId;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Name of the Route Policy.
  final pulumi.Input<String?>? routePolicyName;

  /// Route Policy statements.
  final pulumi.Input<List<RoutePolicyStatementProperties>> statements;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [RoutePolicyArgs].
  /// [addressFamilyType] AddressFamilyType. This parameter decides whether the given ipv4 or ipv6 route policy.
  /// [annotation] Switch configuration description.
  /// [defaultAction] Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  /// [location] The geo-location where the resource lives
  /// [networkFabricId] Arm Resource ID of Network Fabric.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [routePolicyName] Name of the Route Policy.
  /// [statements] Route Policy statements.
  /// [tags] Resource tags.
  new({
    pulumi.Input<dynamic>? addressFamilyType,
    this.annotation,
    pulumi.Input<dynamic>? defaultAction,
    this.location,
    required this.networkFabricId,
    required this.resourceGroupName,
    this.routePolicyName,
    required this.statements,
    this.tags,
  }) : addressFamilyType = addressFamilyType ?? pulumi.Input.fromValue('IPv4'),
       defaultAction = defaultAction ?? pulumi.Input.fromValue('Deny');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamilyType': ?addressFamilyType,
      'annotation': ?annotation,
      'defaultAction': ?defaultAction,
      'location': ?location,
      'networkFabricId': networkFabricId,
      'resourceGroupName': resourceGroupName,
      'routePolicyName': ?routePolicyName,
      'statements':
          pulumi.Input.mapInputValue<
            List<RoutePolicyStatementProperties>,
            List<Map<String, dynamic>>
          >(
            statements,
            (value) =>
                pulumi.Input.encodeList<
                  RoutePolicyStatementProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamilyType: pulumi.decodeOptionalInput(
        map['addressFamilyType'],
        (value) => value,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFabricId: pulumi.decodeInput(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routePolicyName: pulumi.decodeOptionalInput(
        map['routePolicyName'],
        pulumi.decodeString,
      ),
      statements: pulumi.decodeInput(
        map['statements'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutePolicyStatementProperties.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
