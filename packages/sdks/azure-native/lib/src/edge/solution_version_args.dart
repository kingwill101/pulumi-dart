// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';
import 'solution_version_properties.dart';

/// {@template pulumi_edge_solution_version_args_doc}
/// The set of arguments for SolutionVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_solution_version_args_doc}
class const SolutionVersionArgs({
  /// The complex type of the extended location.
  final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation?>?
  extendedLocation,

  /// The resource-specific properties for this resource.
  final pulumi.Input<SolutionVersionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the solution
  required final pulumi.Input<String> solutionName,

  /// Name of the solution version
  final pulumi.Input<String?>? solutionVersionName,

  /// Name of the target
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
      'solutionVersionName': ?solutionVersionName,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SolutionVersionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionName: pulumi.decodeInput(
        map['solutionName'],
        pulumi.decodeString,
      ),
      solutionVersionName: pulumi.decodeOptionalInput(
        map['solutionVersionName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
