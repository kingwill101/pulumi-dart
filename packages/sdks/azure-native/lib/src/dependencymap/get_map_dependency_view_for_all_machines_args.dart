// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dependency_process_filter.dart';

/// {@template pulumi_dependencymap_get_map_dependency_view_for_all_machines_args_doc}
/// Arguments for getMapDependencyViewForAllMachines.
/// {@endtemplate}
/// {@macro pulumi_dependencymap_get_map_dependency_view_for_all_machines_args_doc}
class const GetMapDependencyViewForAllMachinesArgs({
  /// Filters for GetDependencyViewForAllMachines
  final pulumi.Input<DependencyProcessFilter?>? filters,

  /// Maps resource name
  required final pulumi.Input<String> mapName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            DependencyProcessFilter,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'mapName': mapName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        DependencyProcessFilter.fromMap,
      ),
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
