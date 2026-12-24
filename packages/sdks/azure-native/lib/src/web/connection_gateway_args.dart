// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_gateway_definition_properties.dart';

/// {@template pulumi_web_connection_gateway_args_doc}
/// The set of arguments for ConnectionGateway.
/// {@endtemplate}
/// {@macro pulumi_web_connection_gateway_args_doc}
class const ConnectionGatewayArgs({
  /// The connection gateway name
  final pulumi.Input<String?>? connectionGatewayName,

  /// Resource location
  final pulumi.Input<String?>? location,
  final pulumi.Input<ConnectionGatewayDefinitionProperties?>? properties,

  /// The resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionGatewayName': ?connectionGatewayName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGatewayDefinitionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionGatewayName: pulumi.decodeOptionalInput(
        map['connectionGatewayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectionGatewayDefinitionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
