// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_network_endpoint_group_get_network_endpoint_group_args_doc}
/// Arguments for getNetworkEndpointGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_get_network_endpoint_group_get_network_endpoint_group_args_doc}
class const GetNetworkEndpointGroupArgs({
  /// The Network Endpoint Group name.
  /// Provide either this or a `selfLink`.
  final pulumi.Input<String?>? name,

  /// The ID of the project to list versions in.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Network Endpoint Group self_link.
  final pulumi.Input<String?>? selfLink,

  /// The Network Endpoint Group availability zone.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
