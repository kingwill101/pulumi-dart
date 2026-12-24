// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_instance_model_properties.dart';

/// {@template pulumi_migrate_workload_instance_args_doc}
/// The set of arguments for WorkloadInstance.
/// {@endtemplate}
/// {@macro pulumi_migrate_workload_instance_args_doc}
class const WorkloadInstanceArgs({
  /// ModernizeProject name.
  required final pulumi.Input<String> modernizeProjectName,

  /// Workload instance model properties.
  final pulumi.Input<WorkloadInstanceModelProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,

  /// Gets or sets the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Workload instance name.
  final pulumi.Input<String?>? workloadInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modernizeProjectName': modernizeProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadInstanceModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
      'workloadInstanceName': ?workloadInstanceName,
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
        WorkloadInstanceModelProperties.fromMap,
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
      workloadInstanceName: pulumi.decodeOptionalInput(
        map['workloadInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
