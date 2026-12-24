// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_connection_approval_request.dart';

/// {@template pulumi_datafactory_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_datafactory_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The private endpoint connection name.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Core resource properties
  final pulumi.Input<PrivateLinkConnectionApprovalRequest?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkConnectionApprovalRequest,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateLinkConnectionApprovalRequest.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
