// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection.dart';

/// {@template pulumi_streamanalytics_private_endpoint_args_doc}
/// The set of arguments for PrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_private_endpoint_args_doc}
class const PrivateEndpointArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// A list of connections to the remote resource. Immutable after it is set.
  final pulumi.Input<List<PrivateLinkServiceConnection>?>?
  manualPrivateLinkServiceConnections,

  /// The name of the private endpoint.
  final pulumi.Input<String?>? privateEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'manualPrivateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnection>,
            List<Map<String, dynamic>>
          >(
            manualPrivateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointName': ?privateEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      manualPrivateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnection.fromMap,
        ),
      ),
      privateEndpointName: pulumi.decodeOptionalInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
