// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_agent_model_properties.dart';

/// {@template pulumi_migrate_migrate_agent_args_doc}
/// The set of arguments for MigrateAgent.
/// {@endtemplate}
/// {@macro pulumi_migrate_migrate_agent_args_doc}
class const MigrateAgentArgs({
  /// MigrateAgent name.
  final pulumi.Input<String?>? agentName,

  /// ModernizeProject name.
  required final pulumi.Input<String> modernizeProjectName,

  /// MigrateAgent model properties.
  final pulumi.Input<MigrateAgentModelProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,

  /// Gets or sets the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'modernizeProjectName': modernizeProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateAgentModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      modernizeProjectName: pulumi.decodeInput(
        map['modernizeProjectName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MigrateAgentModelProperties.fromMap,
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
