// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_region_instance_group_get_region_instance_group_args_doc}
/// Arguments for getRegionInstanceGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_get_region_instance_group_get_region_instance_group_args_doc}
class const GetRegionInstanceGroupArgs({
  /// The name of the instance group.  One of `name` or `selfLink` must be provided.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If `selfLink` is provided, this value is ignored.  If neither `selfLink`
  /// nor `project` are provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region in which the resource belongs.  If `selfLink`
  /// is provided, this value is ignored.  If neither `selfLink` nor `region` are
  /// provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// The link to the instance group.  One of `name` or `selfLink` must be provided.
  ///
  /// - - -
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
