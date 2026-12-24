// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_policy_statement_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoutePolicy.
class GetRoutePolicyResult {
  /// AddressFamilyType. This parameter decides whether the given ipv4 or ipv6 route policy.
  final String? addressFamilyType;

  /// Administrative state of the resource.
  final String? administrativeState;

  /// Switch configuration description.
  final String? annotation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration state of the resource.
  final String? configurationState;

  /// Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  final String? defaultAction;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// Arm Resource ID of Network Fabric.
  final String? networkFabricId;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Route Policy statements.
  final List<RoutePolicyStatementPropertiesResponse>? statements;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetRoutePolicyResult].
  /// [addressFamilyType] AddressFamilyType. This parameter decides whether the given ipv4 or ipv6 route policy.
  /// [administrativeState] Administrative state of the resource.
  /// [annotation] Switch configuration description.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationState] Configuration state of the resource.
  /// [defaultAction] Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [networkFabricId] Arm Resource ID of Network Fabric.
  /// [provisioningState] Provisioning state of the resource.
  /// [statements] Route Policy statements.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    String? addressFamilyType,
    this.administrativeState,
    this.annotation,
    this.azureApiVersion,
    this.configurationState,
    String? defaultAction,
    this.id,
    this.location,
    this.name,
    this.networkFabricId,
    this.provisioningState,
    this.statements,
    this.systemData,
    this.tags,
    this.type,
  }) : addressFamilyType = addressFamilyType ?? 'IPv4',
       defaultAction = defaultAction ?? 'Deny';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamilyType': ?addressFamilyType,
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'defaultAction': ?defaultAction,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkFabricId': ?networkFabricId,
      'provisioningState': ?provisioningState,
      'statements': ?switch (statements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RoutePolicyStatementPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamilyType: pulumi.decodeOptional(
        map['addressFamilyType'],
        pulumi.decodeString,
      ),
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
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
      defaultAction: pulumi.decodeOptional(
        map['defaultAction'],
        pulumi.decodeString,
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
      statements: pulumi.decodeOptional(
        map['statements'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutePolicyStatementPropertiesResponse.fromMap,
        ),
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
