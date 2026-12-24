// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_deployment_model_properties.dart';

/// {@template pulumi_migrate_workload_deployment_args_doc}
/// The set of arguments for WorkloadDeployment.
/// {@endtemplate}
/// {@macro pulumi_migrate_workload_deployment_args_doc}
class const WorkloadDeploymentArgs({
  /// ModernizeProject name.
  required final pulumi.Input<String> modernizeProjectName,

  /// Workload deployment model properties.
  final pulumi.Input<WorkloadDeploymentModelProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,

  /// Gets or sets the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Workload deployment name.
  final pulumi.Input<String?>? workloadDeploymentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modernizeProjectName': modernizeProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadDeploymentModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
      'workloadDeploymentName': ?workloadDeploymentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modernizeProjectName: pulumi.decodeInput(
        map['modernizeProjectName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        WorkloadDeploymentModelProperties.fromMap,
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
      workloadDeploymentName: pulumi.decodeOptionalInput(
        map['workloadDeploymentName'],
        pulumi.decodeString,
      ),
    );
  }
}
