// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_migrate_agent_args_doc}
/// Arguments for getMigrateAgent.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_migrate_agent_args_doc}
class const GetMigrateAgentArgs({
  /// MigrateAgent name.
  required final pulumi.Input<String> agentName,

  /// ModernizeProject name.
  required final pulumi.Input<String> modernizeProjectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'modernizeProjectName': modernizeProjectName,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      modernizeProjectName: pulumi.decodeInput(
        map['modernizeProjectName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
