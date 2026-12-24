// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';
import 'execution_v2_properties.dart';

/// {@template pulumi_edge_execution_v2_args_doc}
/// The set of arguments for ExecutionV2.
/// {@endtemplate}
/// {@macro pulumi_edge_execution_v2_args_doc}
class const ExecutionV2Args({
  /// The name of the ExecutionV2.
  final pulumi.Input<String?>? executionName,

  /// The complex type of the extended location.
  final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation?>?
  extendedLocation,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ExecutionV2Properties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the WorkflowVersionV2.
  required final pulumi.Input<String> versionName,

  /// Name of the workflow
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionName': ?executionName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionV2Properties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'versionName': versionName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionName: pulumi.decodeOptionalInput(
        map['executionName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ExecutionV2Properties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
