// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_stacks_what_if_result_properties.dart';

/// {@template pulumi_resources_deployment_stacks_what_if_results_at_management_group_args_doc}
/// The set of arguments for DeploymentStacksWhatIfResultsAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_deployment_stacks_what_if_results_at_management_group_args_doc}
class const DeploymentStacksWhatIfResultsAtManagementGroupArgs({
  /// Name of the deployment stack what-if result.
  final pulumi.Input<String?>? deploymentStacksWhatIfResultName,

  /// The geo-location where the resource lives. Required for subscription and management group scoped stacks. The location is inherited from the resource group for resource group scoped stacks.
  final pulumi.Input<String?>? location,

  /// The management group ID.
  required final pulumi.Input<String> managementGroupId,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DeploymentStacksWhatIfResultProperties?>? properties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStacksWhatIfResultName': ?deploymentStacksWhatIfResultName,
      'location': ?location,
      'managementGroupId': managementGroupId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksWhatIfResultProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStacksWhatIfResultName: pulumi.decodeOptionalInput(
        map['deploymentStacksWhatIfResultName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DeploymentStacksWhatIfResultProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
