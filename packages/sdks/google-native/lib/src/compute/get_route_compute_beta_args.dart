// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_route_compute_beta_args_doc}
/// Arguments for getRoute.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_route_compute_beta_args_doc}
class const GetRouteComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> route,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'route': route};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      route: pulumi.decodeInput(map['route'], pulumi.decodeString),
    );
  }
}
