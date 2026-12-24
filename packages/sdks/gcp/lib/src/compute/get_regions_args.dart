// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_regions_get_regions_args_doc}
/// Arguments for getRegions.
/// {@endtemplate}
/// {@macro pulumi_compute_get_regions_get_regions_args_doc}
class const GetRegionsArgs({
  /// Project from which to list available regions. Defaults to project declared in the provider.
  final pulumi.Input<String?>? project,

  /// Allows to filter list of regions based on their current status. Status can be either `UP` or `DOWN`.
  /// Defaults to no filtering (all available regions - both `UP` and `DOWN`).
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
