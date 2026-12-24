// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_interconnect_locations_get_interconnect_locations_args_doc}
/// Arguments for getInterconnectLocations.
/// {@endtemplate}
/// {@macro pulumi_compute_get_interconnect_locations_get_interconnect_locations_args_doc}
class const GetInterconnectLocationsArgs({
  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
