// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_region_instance_group_manager_get_region_instance_group_manager_args_doc}
/// Arguments for getRegionInstanceGroupManager.
/// {@endtemplate}
/// {@macro pulumi_compute_get_region_instance_group_manager_get_region_instance_group_manager_args_doc}
class const GetRegionInstanceGroupManagerArgs({
  /// The name of the instance group. Either `name` or `selfLink` must be provided.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  ///
  /// * `Region` - (Optional) The region where the managed instance group resides. If not provided, the provider region is used.
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? region,

  /// The self link of the instance group. Either `name` or `selfLink` must be provided.
  final pulumi.Input<String?>? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
    );
  }
}
