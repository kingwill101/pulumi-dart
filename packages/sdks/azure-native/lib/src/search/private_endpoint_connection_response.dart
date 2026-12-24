// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties_response.dart';
import 'system_data_response.dart';

/// Describes an existing private endpoint connection to the Azure AI Search service.
class const PrivateEndpointConnectionResponse({
  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Describes the properties of an existing private endpoint connection to the Azure AI Search service.
  final pulumi.Input<PrivateEndpointConnectionPropertiesResponse?>? properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
