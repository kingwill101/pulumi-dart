// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_grafana_properties.dart';
import 'managed_service_identity.dart';
import 'resource_sku.dart';

/// {@template pulumi_dashboard_grafana_args_doc}
/// The set of arguments for Grafana.
/// {@endtemplate}
/// {@macro pulumi_dashboard_grafana_args_doc}
class const GrafanaArgs({
  /// The managed identity of the grafana resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the grafana resource lives
  final pulumi.Input<String?>? location,

  /// Properties specific to the grafana resource.
  final pulumi.Input<ManagedGrafanaProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Sku of the grafana resource.
  final pulumi.Input<ResourceSku?>? sku,

  /// The tags for grafana resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workspace name of Azure Managed Grafana.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedGrafanaProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedGrafanaProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ResourceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
