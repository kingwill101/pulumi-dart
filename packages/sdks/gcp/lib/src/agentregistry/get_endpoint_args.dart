// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agentregistry_get_endpoint_get_endpoint_args_doc}
/// Arguments for getEndpoint.
/// {@endtemplate}
/// {@macro pulumi_agentregistry_get_endpoint_get_endpoint_args_doc}
class const GetEndpointArgs({
  /// The unique identifier for the Endpoint. This or `filter` must be set.
  final pulumi.Input<String?>? endpointId,

  /// A filter string that identifies a unique Endpoint. This or `endpointId` must be set.
  final pulumi.Input<String?>? filter,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointId': ?endpointId,
      'filter': ?filter,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
