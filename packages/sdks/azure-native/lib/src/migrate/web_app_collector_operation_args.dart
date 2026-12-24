// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_agent_properties_base.dart';

/// {@template pulumi_migrate_web_app_collector_operation_args_doc}
/// The set of arguments for WebAppCollectorOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_web_app_collector_operation_args_doc}
class const WebAppCollectorOperationArgs({
  /// Gets or sets the collector agent properties.
  final pulumi.Input<CollectorAgentPropertiesBase?>? agentProperties,

  /// Web app collector ARM name.
  final pulumi.Input<String?>? collectorName,

  /// Gets the discovery site id.
  final pulumi.Input<String?>? discoverySiteId,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorAgentPropertiesBase,
            Map<String, dynamic>
          >(agentProperties, (value) => value.toMap()),
      'collectorName': ?collectorName,
      'discoverySiteId': ?discoverySiteId,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProperties: pulumi.decodeOptionalObjectInput(
        map['agentProperties'],
        CollectorAgentPropertiesBase.fromMap,
      ),
      collectorName: pulumi.decodeOptionalInput(
        map['collectorName'],
        pulumi.decodeString,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
