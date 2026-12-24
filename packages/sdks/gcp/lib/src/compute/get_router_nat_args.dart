// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_router_nat_get_router_nat_args_doc}
/// Arguments for getRouterNat.
/// {@endtemplate}
/// {@macro pulumi_compute_get_router_nat_get_router_nat_args_doc}
class const GetRouterNatArgs({
  /// Name of the NAT service. The name must be 1-63 characters long and
  /// comply with RFC1035.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the router and NAT reside.
  final pulumi.Input<String?>? region,

  /// The name of the Cloud Router in which this NAT will be configured.
  ///
  /// - - -
  required final pulumi.Input<String> router,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'region': ?region,
      'router': router,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      router: pulumi.decodeInput(map['router'], pulumi.decodeString),
    );
  }
}
