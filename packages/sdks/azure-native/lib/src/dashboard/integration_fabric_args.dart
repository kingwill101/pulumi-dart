// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_fabric_properties.dart';

/// {@template pulumi_dashboard_integration_fabric_args_doc}
/// The set of arguments for IntegrationFabric.
/// {@endtemplate}
/// {@macro pulumi_dashboard_integration_fabric_args_doc}
class const IntegrationFabricArgs({
  /// The integration fabric name of Azure Managed Grafana.
  final pulumi.Input<String?>? integrationFabricName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,
  final pulumi.Input<IntegrationFabricProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workspace name of Azure Managed Grafana.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationFabricName': ?integrationFabricName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationFabricProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationFabricName: pulumi.decodeOptionalInput(
        map['integrationFabricName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IntegrationFabricProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
