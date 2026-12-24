// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection.dart';

/// {@template pulumi_powerbi_power_biresource_args_doc}
/// The set of arguments for PowerBIResource.
/// {@endtemplate}
/// {@macro pulumi_powerbi_power_biresource_args_doc}
class const PowerBIResourceArgs({
  /// The name of the Azure resource.
  final pulumi.Input<String?>? azureResourceName,

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location,

  /// Specifies the private endpoint connections of the resource.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the tenant id of the resource.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceName': ?azureResourceName,
      'location': ?location,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceName: pulumi.decodeOptionalInput(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointConnection.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
