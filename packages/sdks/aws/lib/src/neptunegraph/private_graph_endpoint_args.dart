// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_graph_endpoint_timeouts.dart';

/// {@template pulumi_neptunegraph_private_graph_endpoint_private_graph_endpoint_args_doc}
/// The set of arguments for PrivateGraphEndpoint.
/// {@endtemplate}
/// {@macro pulumi_neptunegraph_private_graph_endpoint_private_graph_endpoint_args_doc}
class const PrivateGraphEndpointArgs({
  /// Unique identifier of the Neptune Analytics graph.
  required final pulumi.Input<String> graphIdentifier,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Subnets in which private graph endpoint ENIs are created.
  final pulumi.Input<List<String>?>? subnetIds,
  final pulumi.Input<PrivateGraphEndpointTimeouts?>? timeouts,

  /// VPC in which the private graph endpoint needs to be created.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpcId,

  /// Security groups to be attached to the private graph endpoint. The Neptune Analytics API does not return this value, so Terraform cannot detect drift or repopulate it on import; the value present at creation persists in state until changed in configuration.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graphIdentifier': graphIdentifier,
      'region': ?region,
      'subnetIds': ?subnetIds,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateGraphEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': vpcId,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphIdentifier: pulumi.decodeInput(
        map['graphIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PrivateGraphEndpointTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
