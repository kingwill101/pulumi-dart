// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_zones_get_zones_args_doc}
/// Arguments for getZones.
/// {@endtemplate}
/// {@macro pulumi_compute_get_zones_get_zones_args_doc}
class const GetZonesArgs({
  /// Project from which to list available zones. Defaults to project declared in the provider.
  final pulumi.Input<String?>? project,

  /// Region from which to list available zones. Defaults to region declared in the provider.
  final pulumi.Input<String?>? region,

  /// Allows to filter list of zones based on their current status. Status can be either `UP` or `DOWN`.
  /// Defaults to no filtering (all available zones - both `UP` and `DOWN`).
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
