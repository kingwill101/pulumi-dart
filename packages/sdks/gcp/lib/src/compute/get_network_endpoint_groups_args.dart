// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_network_endpoint_groups_get_network_endpoint_groups_args_doc}
/// Arguments for getNetworkEndpointGroups.
/// {@endtemplate}
/// {@macro pulumi_compute_get_network_endpoint_groups_get_network_endpoint_groups_args_doc}
class const GetNetworkEndpointGroupsArgs({
  /// A filter expression that filters Network Endpoint Groups listed in the response.
  final pulumi.Input<String?>? filter,

  /// The ID of the project to list Network Endpoint Groups in. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The zone to list Network Endpoint Groups for. If `zone` is not specified, the provider-level zone must be set and is used
  /// instead.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
