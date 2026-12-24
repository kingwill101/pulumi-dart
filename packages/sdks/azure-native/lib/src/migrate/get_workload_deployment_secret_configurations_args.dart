// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_workload_deployment_secret_configurations_args_doc}
/// Arguments for getWorkloadDeploymentSecretConfigurations.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_workload_deployment_secret_configurations_args_doc}
class const GetWorkloadDeploymentSecretConfigurationsArgs({
  /// ModernizeProject name.
  required final pulumi.Input<String> modernizeProjectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,

  /// Workload deployment name.
  required final pulumi.Input<String> workloadDeploymentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modernizeProjectName': modernizeProjectName,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'workloadDeploymentName': workloadDeploymentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      workloadDeploymentName: pulumi.decodeInput(
        map['workloadDeploymentName'],
        pulumi.decodeString,
      ),
    );
  }
}
